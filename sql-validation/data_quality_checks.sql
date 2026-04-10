-- ============================================================
-- DATA QUALITY CHECKS
-- ============================================================

-- 1) Duplicate order IDs in source_orders
SELECT order_id, COUNT(*) AS duplicate_count
FROM source_orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 2) Null mandatory keys in staging or curated layer
SELECT *
FROM stg_orders
WHERE order_id IS NULL
   OR customer_id IS NULL
   OR product_id IS NULL;

-- 3) Unsupported payment statuses
SELECT DISTINCT status
FROM source_payments
WHERE status NOT IN ('SUCCESS', 'FAILED', 'PENDING', 'REFUNDED', 'CANCELLED');

-- 4) Unexpected negative sales values
SELECT *
FROM fact_sales
WHERE gross_amount < 0;

-- 5) Duplicate business grain in fact table
SELECT order_id, product_key, COUNT(*) AS row_count
FROM fact_sales
GROUP BY order_id, product_key
HAVING COUNT(*) > 1;

-- 6) Fact rows with missing dimension mapping
SELECT f.*
FROM fact_sales f
LEFT JOIN dim_customer c ON f.customer_key = c.customer_key
LEFT JOIN dim_product p ON f.product_key = p.product_key
WHERE c.customer_key IS NULL
   OR p.product_key IS NULL;
