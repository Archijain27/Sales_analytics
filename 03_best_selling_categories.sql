-- Q3. Best-selling product categories by units sold
SELECT
    c.category_name,
    SUM(od.quantity) AS units_sold,
    ROUND(SUM(od.unit_price * od.quantity * (1 - od.discount))::numeric, 2)
        AS category_revenue
FROM order_details AS od
JOIN products AS p ON p.product_id = od.product_id
JOIN categories AS c ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY units_sold DESC;
