-- Q1. Top 10 customers by discounted revenue
-- Revenue = unit_price * quantity * (1 - discount)
SELECT
    c.company_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(od.unit_price * od.quantity * (1 - od.discount))::numeric, 2)
        AS total_revenue
FROM customers AS c
JOIN orders AS o ON o.customer_id = c.customer_id
JOIN order_details AS od ON od.order_id = o.order_id
GROUP BY c.customer_id, c.company_name
ORDER BY total_revenue DESC
LIMIT 10;
