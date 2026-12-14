USE ecommerce;
-- 183 Ignore cancelled orders when counting product units.
WITH sales AS (
  SELECT p.product_id, p.product_name,
         COALESCE(SUM(CASE WHEN o.status = 'delivered' THEN oi.quantity ELSE 0 END), 0) AS units_sold
  FROM products AS p LEFT JOIN order_items AS oi ON oi.product_id = p.product_id
  LEFT JOIN orders AS o ON o.order_id = oi.order_id
  GROUP BY p.product_id, p.product_name
)
SELECT product_name, units_sold,
       DENSE_RANK() OVER (ORDER BY units_sold DESC) AS sales_rank
FROM sales ORDER BY sales_rank, product_name;
-- 184 Recognize only orders marked delivered.
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS revenue_month,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM orders AS o JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE o.status = 'delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m') ORDER BY revenue_month;
-- 185 Use the latest seeded order as a reproducible reference point.
WITH reference_date AS (
  SELECT MAX(order_date) AS latest_sample_order FROM orders
), delivered_history AS (
  SELECT customer_id, MAX(order_date) AS last_delivered_order
  FROM orders WHERE status = 'delivered' GROUP BY customer_id
)
SELECT c.customer_id, c.first_name, c.last_name, h.last_delivered_order
FROM customers AS c LEFT JOIN delivered_history AS h ON h.customer_id = c.customer_id
CROSS JOIN reference_date AS r
WHERE h.last_delivered_order IS NULL
   OR h.last_delivered_order < r.latest_sample_order - INTERVAL 180 DAY
ORDER BY c.customer_id;
-- 186 Any order status counts as having placed an order.
SELECT c.customer_id, c.first_name, c.last_name, c.email
FROM customers AS c
WHERE NOT EXISTS (SELECT 1 FROM orders AS o WHERE o.customer_id = c.customer_id);
-- 187 Include customers without delivered lines and count spend as zero.
SELECT c.customer_id, c.first_name, c.last_name,
       COALESCE(SUM(CASE WHEN o.status = 'delivered'
                         THEN oi.quantity * oi.unit_price ELSE 0 END), 0) AS lifetime_value
FROM customers AS c LEFT JOIN orders AS o ON o.customer_id = c.customer_id
LEFT JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.first_name, c.last_name ORDER BY lifetime_value DESC;
-- 188 The correlated average is restricted to the same department.
USE employee_management;
SELECT e.employee_id, e.first_name, e.last_name, d.department_name, e.salary
FROM employees AS e JOIN departments AS d ON d.department_id = e.department_id
WHERE e.salary > (SELECT AVG(e2.salary) FROM employees AS e2
                  WHERE e2.department_id = e.department_id)
ORDER BY d.department_name, e.salary DESC;
-- 189 Unique constraint should make this query return no rows.
USE ecommerce;
SELECT email, COUNT(*) AS occurrences FROM customers
GROUP BY email HAVING COUNT(*) > 1;
-- 190 Aggregate to order grain before the cumulative window.
WITH order_revenue AS (
  SELECT o.order_id, o.order_date, SUM(oi.quantity * oi.unit_price) AS revenue
  FROM orders AS o JOIN order_items AS oi ON oi.order_id = o.order_id
  WHERE o.status = 'delivered' GROUP BY o.order_id, o.order_date
)
SELECT order_id, order_date, revenue,
       SUM(revenue) OVER (ORDER BY order_date, order_id) AS running_revenue
FROM order_revenue ORDER BY order_date, order_id;
-- 191 Dense ranks retain equal-price ties within category.
SELECT p.product_name, c.category_name, p.unit_price,
       DENSE_RANK() OVER (PARTITION BY p.category_id ORDER BY p.unit_price DESC) AS category_price_rank
FROM products AS p JOIN categories AS c ON c.category_id = p.category_id
ORDER BY c.category_name, category_price_rank;
-- 192 Calculate delivered counts and value without excluding zero-order customers.
SELECT c.customer_id, c.first_name, c.last_name,
       COUNT(DISTINCT CASE WHEN o.status = 'delivered' THEN o.order_id END) AS delivered_orders,
       COALESCE(SUM(CASE WHEN o.status = 'delivered'
                         THEN oi.quantity * oi.unit_price ELSE 0 END), 0) AS delivered_spend,
       CASE WHEN COUNT(DISTINCT CASE WHEN o.status = 'delivered' THEN o.order_id END) = 0 THEN 'no delivered orders'
            WHEN COUNT(DISTINCT CASE WHEN o.status = 'delivered' THEN o.order_id END) = 1 THEN 'one-time'
            ELSE 'repeat' END AS customer_segment
FROM customers AS c LEFT JOIN orders AS o ON o.customer_id = c.customer_id
LEFT JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.first_name, c.last_name ORDER BY c.customer_id;
