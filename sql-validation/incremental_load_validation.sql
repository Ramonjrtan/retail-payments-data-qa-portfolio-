-- ============================================================
-- INCREMENTAL LOAD / RERUN VALIDATION
-- ============================================================

-- 1) Check multiple loads for same business date
SELECT
    business_date,
    COUNT(*) AS load_runs
FROM etl_load_audit
GROUP BY business_date
HAVING COUNT(*) > 1;

-- 2) Compare row count before and after rerun
SELECT
    business_date,
    source_row_count,
    loaded_row_count,
    rejected_row_count
FROM etl_load_audit
ORDER BY business_date DESC;

-- 3) Detect duplicate facts after rerun
SELECT
    order_id,
    product_key,
    COUNT(*) AS duplicate_count
FROM fact_sales
GROUP BY order_id, product_key
HAVING COUNT(*) > 1;

-- 4) Confirm rerun does not change validated totals unexpectedly
SELECT
    order_date,
    SUM(net_revenue) AS net_revenue_after_rerun
FROM fact_sales
GROUP BY order_date
ORDER BY order_date;
