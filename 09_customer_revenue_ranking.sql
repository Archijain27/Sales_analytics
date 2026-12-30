-- Q9. Customer revenue ranking using a window function
-- RANK assigns the same rank to tied revenue values.
WITH customer_revenue AS (
    SELECT
        c.customer_id,
        c.company_name,
        SUM(od.unit_price * od.quantity * (1 - od.discount)) AS total_revenue,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers AS c
    JOIN orders AS o ON o.customer_id = c.customer_id
    JOIN order_details AS od ON od.order_id = o.order_id
    GROUP BY c.customer_id, c.company_name
),
ranked_customers AS (
    SELECT
        customer_id,
        company_name,
        total_orders,
        total_revenue,
        RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank
    FROM customer_revenue
)
SELECT
    revenue_rank,
    customer_id,
    company_name,
    total_orders,
    ROUND(total_revenue::numeric, 2) AS total_revenue
FROM ranked_customers
ORDER BY revenue_rank, company_name
LIMIT 10;
