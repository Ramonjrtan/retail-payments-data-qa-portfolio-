-- ============================================================
-- RECONCILIATION CHECKS
-- Purpose: validate source vs warehouse financial accuracy
-- ============================================================

-- 1) Successful source payments vs warehouse gross revenue
SELECT
    SUM(amount) AS source_success_amount
FROM source_payments
WHERE status = 'SUCCESS';

SELECT
    SUM(gross_amount) AS warehouse_gross_amount
FROM fact_sales;

-- 2) Approved refunds vs warehouse refund deductions
SELECT
    SUM(refund_amount) AS source_approved_refunds
FROM source_refunds
WHERE refund_status = 'APPROVED';

SELECT
    SUM(refund_amount) AS warehouse_refund_amount
FROM fact_sales;

-- 3) Net revenue validation
SELECT
    SUM(amount) AS source_success_amount
FROM source_payments
WHERE status = 'SUCCESS';

SELECT
    SUM(refund_amount) AS source_approved_refunds
FROM source_refunds
WHERE refund_status = 'APPROVED';

SELECT
    SUM(net_revenue) AS warehouse_net_revenue
FROM fact_sales;

-- 4) Daily reconciliation
SELECT
    payment_date,
    SUM(amount) AS source_success_amount
FROM source_payments
WHERE status = 'SUCCESS'
GROUP BY payment_date
ORDER BY payment_date;

SELECT
    order_date,
    SUM(gross_amount) AS warehouse_gross_amount,
    SUM(refund_amount) AS warehouse_refunds,
    SUM(net_revenue) AS warehouse_net_revenue
FROM fact_sales
GROUP BY order_date
ORDER BY order_date;

-- 5) Count reconciliation
SELECT COUNT(*) AS source_success_count
FROM source_payments
WHERE status = 'SUCCESS';

SELECT COUNT(*) AS warehouse_fact_count
FROM fact_sales;
