USE ecommerce;
-- 129 LEFT JOIN keeps customers with no orders.
CREATE OR REPLACE VIEW v_customer_order_counts AS
SELECT c.customer_id, COUNT(o.order_id) AS order_count
FROM customers AS c LEFT JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id;
-- 130 Filter the stored aggregate through its view.
SELECT customer_id, order_count FROM v_customer_order_counts
WHERE order_count >= 2 ORDER BY order_count DESC, customer_id;
-- 131 Summarize line quantities without dropping unsold products.
CREATE OR REPLACE VIEW v_product_units_sold AS
SELECT p.product_id, p.product_name, COALESCE(SUM(oi.quantity), 0) AS units_sold
FROM products AS p LEFT JOIN order_items AS oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name;
-- 132 Deliberately omit the email field from this projection.
CREATE OR REPLACE VIEW v_customer_directory AS
SELECT customer_id, CONCAT(first_name, ' ', last_name) AS full_name, city
FROM customers;
-- 133 The date predicate is evaluated when the view is queried.
USE library_management;
CREATE OR REPLACE VIEW v_overdue_loans AS
SELECT loan_id, member_id, book_id, borrowed_on, due_on
FROM loans WHERE returned_on IS NULL AND due_on < CURRENT_DATE;
-- 134 Average and count at department grain.
USE employee_management;
CREATE OR REPLACE VIEW v_department_payroll AS
SELECT d.department_id, d.department_name, COUNT(e.employee_id) AS headcount,
       AVG(e.salary) AS average_salary
FROM departments AS d JOIN employees AS e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name;
-- 135 Recreate the procedure safely, then define the parameterized result set.
USE ecommerce;
DROP PROCEDURE IF EXISTS get_active_products_by_category;
DELIMITER //
CREATE PROCEDURE get_active_products_by_category(IN p_category_id INT)
BEGIN
  SELECT product_id, product_name, unit_price, stock_quantity
  FROM products
  WHERE category_id = p_category_id AND active = TRUE
  ORDER BY product_name;
END//
DELIMITER ;
-- 136 The procedure returns the active items for category 1.
CALL get_active_products_by_category(1);
-- 137 Return one scalar count even when the customer has no orders.
DROP PROCEDURE IF EXISTS get_customer_order_count;
DELIMITER //
CREATE PROCEDURE get_customer_order_count(IN p_customer_id INT)
BEGIN
  SELECT p_customer_id AS customer_id, COUNT(order_id) AS order_count
  FROM orders WHERE customer_id = p_customer_id;
END//
DELIMITER ;
-- 138 Filter routines by this current schema.
SELECT routine_name, routine_type FROM information_schema.routines
WHERE routine_schema = DATABASE() ORDER BY routine_name;
-- 139 Invoker permissions are evaluated when the view is accessed.
USE university_management;
CREATE OR REPLACE ALGORITHM = UNDEFINED
SQL SECURITY INVOKER VIEW v_course_departments AS
SELECT c.course_code, c.course_name, d.department_name
FROM courses AS c JOIN departments AS d ON d.department_id = c.department_id;
-- 140 List view metadata in the current schema.
USE employee_management;
SELECT table_name AS view_name, view_definition
FROM information_schema.views
WHERE table_schema = DATABASE() ORDER BY table_name;
