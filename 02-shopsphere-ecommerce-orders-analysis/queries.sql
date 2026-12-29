-- 01_row_count_checks
-- Row-count checks after every join (guards against fan-out / silent row loss)
SELECT 'orders' AS check_name, COUNT(*) AS rows_found FROM orders
UNION ALL SELECT 'orders joined to customers', COUNT(*) FROM orders o JOIN customers c ON c.customer_id=o.customer_id
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_items joined to orders+products', COUNT(*)
  FROM order_items oi JOIN orders o ON o.order_id=oi.order_id JOIN products p ON p.product_id=oi.product_id;

-- 02_monthly_revenue
SELECT strftime('%Y-%m',o.order_date) AS month, COUNT(DISTINCT o.order_id) AS orders,
ROUND(SUM(oi.line_revenue_gbp),2) AS revenue_gbp,
ROUND(SUM(oi.line_revenue_gbp)/COUNT(DISTINCT o.order_id),2) AS avg_order_value_gbp
FROM orders o JOIN order_items oi ON oi.order_id=o.order_id
WHERE o.status='Completed' GROUP BY month ORDER BY month;

-- 03_segment_value
SELECT c.segment, COUNT(DISTINCT c.customer_id) AS customers,
COUNT(DISTINCT o.order_id) AS orders, ROUND(SUM(oi.line_revenue_gbp),2) AS revenue_gbp,
ROUND(SUM(oi.line_revenue_gbp)/COUNT(DISTINCT c.customer_id),2) AS revenue_per_customer_gbp
FROM customers c JOIN orders o ON o.customer_id=c.customer_id
JOIN order_items oi ON oi.order_id=o.order_id
WHERE o.status='Completed' GROUP BY c.segment ORDER BY revenue_gbp DESC;

-- 04_repeat_customers
WITH per_customer AS (
 SELECT customer_id, COUNT(*) AS completed_orders FROM orders WHERE status='Completed' GROUP BY customer_id)
SELECT CASE WHEN completed_orders=1 THEN 'One order' WHEN completed_orders BETWEEN 2 AND 4 THEN '2-4 orders'
 ELSE '5+ orders' END AS customer_group, COUNT(*) AS customers
FROM per_customer GROUP BY customer_group;

-- 05_top_products
SELECT p.product_name,p.category,SUM(oi.quantity) AS units,
ROUND(SUM(oi.line_revenue_gbp),2) AS revenue_gbp
FROM order_items oi JOIN products p ON p.product_id=oi.product_id
JOIN orders o ON o.order_id=oi.order_id WHERE o.status='Completed'
GROUP BY p.product_id ORDER BY revenue_gbp DESC LIMIT 10;

-- 06_channel_performance
SELECT o.channel,COUNT(DISTINCT o.order_id) AS orders,
ROUND(SUM(oi.line_revenue_gbp),2) AS revenue_gbp,
ROUND(SUM(oi.line_revenue_gbp)/COUNT(DISTINCT o.order_id),2) AS avg_order_value_gbp
FROM orders o JOIN order_items oi ON oi.order_id=o.order_id
WHERE o.status='Completed' GROUP BY o.channel ORDER BY revenue_gbp DESC;

-- 07_at_risk_customers
-- Previously valuable customers with no completed order in the last 180 days of the dataset
SELECT c.customer_id,c.segment,c.region,MAX(o.order_date) AS last_order_date,
COUNT(DISTINCT o.order_id) AS completed_orders
FROM customers c JOIN orders o ON o.customer_id=c.customer_id AND o.status='Completed'
GROUP BY c.customer_id
HAVING MAX(o.order_date) < date((SELECT MAX(order_date) FROM orders),'-180 days')
ORDER BY completed_orders DESC LIMIT 25;

-- 08_category_margin
SELECT p.category,SUM(oi.quantity) AS units,
ROUND(SUM(oi.line_revenue_gbp),2) AS revenue_gbp,
ROUND(SUM(oi.quantity*p.unit_cost_gbp),2) AS cost_gbp,
ROUND(1-SUM(oi.quantity*p.unit_cost_gbp)/SUM(oi.line_revenue_gbp),4) AS gross_margin
FROM order_items oi JOIN products p ON p.product_id=oi.product_id
JOIN orders o ON o.order_id=oi.order_id WHERE o.status='Completed'
GROUP BY p.category ORDER BY revenue_gbp DESC;
