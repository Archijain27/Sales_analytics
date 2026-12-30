-- Q6. Year-over-year revenue growth
-- Revenue is assigned to the calendar year of order_date.
-- LAG compares each year with the previous calendar year.
WITH annual_revenue AS (
    SELECT
        EXTRACT(YEAR FROM o.order_date)::int AS revenue_year,
        SUM(od.unit_price * od.quantity * (1 - od.discount)) AS revenue
    FROM orders AS o
    JOIN order_details AS od ON od.order_id = o.order_id
    GROUP BY EXTRACT(YEAR FROM o.order_date)
),
with_previous_year AS (
    SELECT
        revenue_year,
        revenue,
        LAG(revenue) OVER (ORDER BY revenue_year) AS previous_year_revenue
    FROM annual_revenue
)
SELECT
    revenue_year,
    ROUND(revenue::numeric, 2) AS revenue,
    ROUND(previous_year_revenue::numeric, 2) AS previous_year_revenue,
    ROUND(
        ((revenue - previous_year_revenue) / NULLIF(previous_year_revenue, 0) * 100)::numeric,
        2
    ) AS yoy_growth_pct
FROM with_previous_year
ORDER BY revenue_year;
