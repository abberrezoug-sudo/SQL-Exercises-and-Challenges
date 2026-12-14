USE ecommerce;
-- 077 Compare each product with one scalar average.
SELECT product_id, product_name, unit_price FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products);
-- 078 Company-wide scalar comparison.
USE employee_management;
SELECT employee_id, first_name, last_name, salary FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees) ORDER BY salary DESC;
-- 079 EXISTS tests whether at least one matching child exists.
USE university_management;
SELECT c.course_id, c.course_code, c.course_name FROM courses AS c
WHERE EXISTS (SELECT 1 FROM enrollments AS e WHERE e.course_id = c.course_id);
-- 080 NOT EXISTS is safe when the subquery could contain NULL values.
USE ecommerce;
SELECT c.customer_id, c.first_name, c.last_name FROM customers AS c
WHERE NOT EXISTS (SELECT 1 FROM orders AS o WHERE o.customer_id = c.customer_id);
-- 081 The inner query is correlated to the outer department.
USE employee_management;
SELECT e.employee_id, e.first_name, e.last_name, e.salary
FROM employees AS e
WHERE e.salary > (SELECT AVG(e2.salary) FROM employees AS e2
                  WHERE e2.department_id = e.department_id);
-- 082 Equality to MAX retains ties.
USE ecommerce;
SELECT product_id, product_name, unit_price FROM products
WHERE unit_price = (SELECT MAX(unit_price) FROM products);
-- 083 IN matches student IDs produced by the grade subquery.
USE university_management;
SELECT student_id, first_name, last_name FROM students
WHERE student_id IN (SELECT student_id FROM enrollments WHERE grade >= 95);
-- 084 Nested membership traces line items to category IDs.
USE ecommerce;
SELECT category_id, category_name FROM categories
WHERE category_id IN (
  SELECT category_id FROM products WHERE product_id IN
    (SELECT product_id FROM order_items)
);
-- 085 A correlated maximum comparison includes all ties.
USE employee_management;
SELECT e.employee_id, e.first_name, e.last_name, e.department_id, e.salary
FROM employees AS e
WHERE e.salary = (SELECT MAX(e2.salary) FROM employees AS e2
                  WHERE e2.department_id = e.department_id);
-- 086 Calculate one total per order, then compare to mean order value.
USE ecommerce;
SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders AS o JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.order_id
HAVING SUM(oi.quantity * oi.unit_price) >
  (SELECT AVG(order_total) FROM (
    SELECT SUM(oi2.quantity * oi2.unit_price) AS order_total
    FROM order_items AS oi2 GROUP BY oi2.order_id
  ) AS order_totals)
ORDER BY order_total DESC;
-- 087 Resolve student IDs through the selected course's enrollment rows.
USE university_management;
SELECT student_id, first_name, last_name FROM students
WHERE student_id IN (
  SELECT student_id FROM enrollments
  WHERE course_id = (SELECT course_id FROM courses WHERE course_code = 'MATH120')
);
-- 088 Compare active account balances against active-account average.
USE banking_system;
SELECT account_id, customer_id, balance FROM accounts
WHERE status = 'active' AND balance >
  (SELECT AVG(balance) FROM accounts WHERE status = 'active');
-- 089 UNION removes duplicate members if a member appears in both sets.
USE library_management;
SELECT member_id, 'has loans' AS loan_status FROM loans GROUP BY member_id
UNION
SELECT m.member_id, 'no loans' FROM members AS m
WHERE NOT EXISTS (SELECT 1 FROM loans AS l WHERE l.member_id = m.member_id);
-- 090 UNION returns each qualifying patient only once.
USE hospital_management;
SELECT patient_id FROM appointments WHERE status = 'scheduled'
UNION
SELECT patient_id FROM appointments WHERE status = 'completed';
-- 091 UNION ALL preserves both disjoint payment-status result sets.
USE ecommerce;
SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_total, 'paid' AS payment_status
FROM orders AS o JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE EXISTS (SELECT 1 FROM payments AS p WHERE p.order_id = o.order_id)
GROUP BY o.order_id
UNION ALL
SELECT o.order_id, SUM(oi.quantity * oi.unit_price), 'unpaid'
FROM orders AS o JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE NOT EXISTS (SELECT 1 FROM payments AS p WHERE p.order_id = o.order_id)
GROUP BY o.order_id;
-- 092 CASE assigns a stable band to each price.
SELECT product_name, unit_price,
       CASE WHEN unit_price < 25 THEN 'budget'
            WHEN unit_price <= 100 THEN 'standard'
            ELSE 'premium' END AS price_tier
FROM products ORDER BY unit_price, product_id;
