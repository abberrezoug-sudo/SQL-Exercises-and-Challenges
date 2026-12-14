USE ecommerce;
-- 093 Inspect the target row before writing.
SELECT customer_id, city FROM customers WHERE customer_id = 10;
-- 094 Keep the change local to this transaction.
START TRANSACTION;
UPDATE customers SET city = 'Cambridge' WHERE customer_id = 10;
SELECT customer_id, city FROM customers WHERE customer_id = 10;
ROLLBACK;
-- 095 Generated key can be observed before rollback.
USE university_management;
START TRANSACTION;
INSERT INTO courses (course_code, course_name, credits, department_id)
VALUES ('TMP101', 'Temporary Practice Course', 1, 1);
SELECT * FROM courses WHERE course_code = 'TMP101';
ROLLBACK;
-- 096 Delete child rows before parent to satisfy the foreign key.
USE ecommerce;
START TRANSACTION;
DELETE FROM order_items WHERE order_id = 6;
DELETE FROM orders WHERE order_id = 6;
ROLLBACK;
-- 097 Use a unique email for the sample insert.
USE library_management;
START TRANSACTION;
INSERT INTO members (full_name, email, joined_on, membership_status)
VALUES ('Practice Member', 'practice.member@library.example', CURRENT_DATE, 'active');
SELECT * FROM members WHERE email = 'practice.member@library.example';
ROLLBACK;
-- 098 UPDATE JOIN targets employees in the named department.
USE employee_management;
START TRANSACTION;
UPDATE employees AS e JOIN departments AS d ON d.department_id = e.department_id
SET e.salary = ROUND(e.salary * 1.02, 2)
WHERE d.department_name = 'Engineering';
SELECT employee_id, salary FROM employees WHERE department_id = 1 ORDER BY employee_id;
ROLLBACK;
-- 099 This amount and FK are valid for the sample schema.
USE ecommerce;
START TRANSACTION;
INSERT INTO payments (order_id, payment_date, amount, payment_method)
VALUES (9, CURRENT_DATE, 18.00, 'card');
SELECT * FROM payments WHERE order_id = 9 ORDER BY payment_id DESC LIMIT 1;
ROLLBACK;
-- 100 A single primary-key predicate limits the delete.
USE hospital_management;
START TRANSACTION;
DELETE FROM appointments WHERE appointment_id = 5;
SELECT ROW_COUNT() AS deleted_rows;
ROLLBACK;
-- 101 The PK duplicate branch updates existing inventory.
USE ecommerce;
START TRANSACTION;
INSERT INTO products (product_id, product_name, category_id, unit_price, stock_quantity, active)
VALUES (2, 'USB-C Hub', 1, 39.50, 41, TRUE)
ON DUPLICATE KEY UPDATE stock_quantity = VALUES(stock_quantity);
SELECT product_id, stock_quantity FROM products WHERE product_id = 2;
ROLLBACK;
-- 102 A temporary table is scoped to the current connection.
CREATE TEMPORARY TABLE active_product_report AS
SELECT product_id, product_name FROM products WHERE active = TRUE;
SELECT COUNT(*) AS active_products FROM active_product_report;
DROP TEMPORARY TABLE active_product_report;
-- 103 The anti-subquery protects any expired member with loan history.
USE library_management;
START TRANSACTION;
DELETE FROM members
WHERE membership_status = 'expired'
  AND NOT EXISTS (SELECT 1 FROM loans WHERE loans.member_id = members.member_id);
SELECT ROW_COUNT() AS deleted_members;
ROLLBACK;
-- 104 Instructor 1 exists and is a valid foreign key.
USE university_management;
START TRANSACTION;
UPDATE courses SET instructor_id = 1 WHERE course_code = 'CS405';
SELECT course_code, instructor_id FROM courses WHERE course_code = 'CS405';
ROLLBACK;
-- 105 Update to a unique address and undo it.
USE banking_system;
START TRANSACTION;
UPDATE customers SET email = 'theo.updated@bank.example' WHERE customer_id = 6;
SELECT customer_id, email FROM customers WHERE customer_id = 6;
ROLLBACK;
-- 106 Remove child links but retain the project itself.
USE employee_management;
START TRANSACTION;
DELETE FROM project_assignments WHERE project_id = 3;
SELECT ROW_COUNT() AS removed_assignments;
ROLLBACK;
