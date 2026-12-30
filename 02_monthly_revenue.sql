-- Q2. Monthly discounted revenue
SELECT
    DATE_TRUNC('month', o.order_date)::date AS order_month,
    ROUND(SUM(od.unit_price * od.quantity * (1 - od.discount))::numeric, 2)
        AS monthly_revenue
FROM orders AS o
JOIN order_details AS od ON od.order_id = o.order_id
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY order_month;
