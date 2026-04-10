-- ============================================================
-- DASHBOARD KPI VALIDATION
-- Purpose: compare backend values to dashboard metrics
-- ============================================================

-- KPI 1: Net revenue
SELECT
    SUM(net_revenue) AS expected_net_revenue
FROM fact_sales;

-- KPI 2: Gross revenue by date
SELECT
    order_date,
    SUM(gross_amount) AS expected_gross_revenue
FROM fact_sales
GROUP BY order_date
ORDER BY order_date;

-- KPI 3: Refund totals by date
SELECT
    order_date,
    SUM(refund_amount) AS expected_refunds
FROM fact_sales
GROUP BY order_date
ORDER BY order_date;

-- KPI 4: Revenue by region
SELECT
    region,
    SUM(net_revenue) AS expected_net_revenue
FROM fact_sales
GROUP BY region
ORDER BY expected_net_revenue DESC;

-- KPI 5: Revenue by channel
SELECT
    channel,
    SUM(net_revenue) AS expected_net_revenue
FROM fact_sales
GROUP BY channel
ORDER BY expected_net_revenue DESC;

-- KPI 6: Successful order count
SELECT
    COUNT(*) AS successful_order_count
FROM fact_sales;
