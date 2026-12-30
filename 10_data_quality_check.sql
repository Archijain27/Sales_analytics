-- Q10. Basic data-quality checks
-- Expected result for this supplied Northwind dump: all issue_count values are 0.
SELECT
    'Duplicate order_details key (order_id, product_id)' AS check_name,
    COUNT(*) AS issue_count
FROM (
    SELECT order_id, product_id
    FROM order_details
    GROUP BY order_id, product_id
    HAVING COUNT(*) > 1
) AS duplicate_lines

UNION ALL

SELECT
    'Invalid order_details values (negative price, non-positive quantity, or discount outside 0..1)',
    COUNT(*)
FROM order_details
WHERE unit_price < 0
   OR quantity <= 0
   OR discount < 0
   OR discount > 1

UNION ALL

SELECT
    'Order details with no matching order',
    COUNT(*)
FROM order_details AS od
LEFT JOIN orders AS o ON o.order_id = od.order_id
WHERE o.order_id IS NULL

UNION ALL

SELECT
    'Orders with no matching customer',
    COUNT(*)
FROM orders AS o
LEFT JOIN customers AS c ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;
