-- Source total
SELECT SUM(amount)
FROM source_payments
WHERE status = 'SUCCESS';

-- Warehouse total
SELECT SUM(payment_amount)
FROM fact_payments;

-- Refund validation
SELECT SUM(amount)
FROM source_payments
WHERE status = 'REFUNDED';