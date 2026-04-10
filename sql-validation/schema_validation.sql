-- ============================================================
-- SCHEMA / MODEL VALIDATION
-- ============================================================

-- 1) Column existence and data types
SELECT table_name, column_name, data_type
FROM information_schema.columns
WHERE table_name IN ('stg_orders', 'stg_payments', 'fact_sales', 'dim_customer', 'dim_product')
ORDER BY table_name, ordinal_position;

-- 2) Verify primary business fields are populated in fact table
SELECT *
FROM fact_sales
WHERE order_id IS NULL
   OR order_date IS NULL
   OR customer_key IS NULL
   OR product_key IS NULL;

-- 3) Verify duplicate dimension business keys do not exist
SELECT customer_id, COUNT(*) AS duplicate_count
FROM dim_customer
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT product_id, COUNT(*) AS duplicate_count
FROM dim_product
GROUP BY product_id
HAVING COUNT(*) > 1;
