-- Q5. Orders by customer state/region
SELECT
    COALESCE(c.region, 'Not specified') AS customer_state_region,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers AS c
JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.region
ORDER BY total_orders DESC, customer_state_region;
