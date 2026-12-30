-- Q8. Monthly customer cohort retention
-- Cohort = month of a customer's first-ever order in this dataset.
-- Active in a month = placed at least one order in that calendar month.
-- Output includes zero-activity months so it forms a complete retention table.
WITH customer_months AS (
    SELECT DISTINCT
        customer_id,
        DATE_TRUNC('month', order_date)::date AS activity_month
    FROM orders
),
customer_cohorts AS (
    SELECT customer_id, MIN(activity_month) AS cohort_month
    FROM customer_months
    GROUP BY customer_id
),
cohort_sizes AS (
    SELECT cohort_month, COUNT(*) AS cohort_size
    FROM customer_cohorts
    GROUP BY cohort_month
),
cohort_activity AS (
    SELECT
        cc.cohort_month,
        cm.activity_month,
        COUNT(DISTINCT cm.customer_id) AS active_customers
    FROM customer_months AS cm
    JOIN customer_cohorts AS cc ON cc.customer_id = cm.customer_id
    GROUP BY cc.cohort_month, cm.activity_month
),
calendar_months AS (
    SELECT DISTINCT activity_month FROM customer_months
),
cohort_month_grid AS (
    SELECT
        cs.cohort_month,
        cs.cohort_size,
        cal.activity_month,
        (
            (EXTRACT(YEAR FROM cal.activity_month) - EXTRACT(YEAR FROM cs.cohort_month)) * 12
            + EXTRACT(MONTH FROM cal.activity_month) - EXTRACT(MONTH FROM cs.cohort_month)
        )::int AS months_since_first_order
    FROM cohort_sizes AS cs
    JOIN calendar_months AS cal ON cal.activity_month >= cs.cohort_month
)
SELECT
    g.cohort_month,
    g.months_since_first_order,
    g.cohort_size,
    COALESCE(ca.active_customers, 0) AS active_customers,
    ROUND(
        100.0 * COALESCE(ca.active_customers, 0) / NULLIF(g.cohort_size, 0),
        2
    ) AS retention_pct
FROM cohort_month_grid AS g
LEFT JOIN cohort_activity AS ca
    ON ca.cohort_month = g.cohort_month
   AND ca.activity_month = g.activity_month
ORDER BY g.cohort_month, g.months_since_first_order;
