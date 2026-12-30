-- Q4. Average shipping-date variance against required date, in days
-- Negative means the order was shipped before its required date.
-- This is not actual doorstep delivery time.
SELECT
    COUNT(*) AS orders_with_both_dates,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (shipped_date - required_date)) / 86400.0)::numeric,
        2
    ) AS avg_shipping_delay_days
FROM orders
WHERE shipped_date IS NOT NULL
  AND required_date IS NOT NULL;
