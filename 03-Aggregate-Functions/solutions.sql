USE ecommerce;
-- 031 COUNT(*) counts customer rows.
SELECT COUNT(*) AS customer_count FROM customers;
-- 032 COUNT(column) ignores NULL department IDs.
USE university_management;
SELECT COUNT(department_id) AS assigned_students FROM students;
-- 033 Add all line quantities.
USE ecommerce;
SELECT SUM(quantity) AS units_sold FROM order_items;
-- 034 Mean list price to cents.
SELECT ROUND(AVG(unit_price), 2) AS average_price FROM products;
-- 035 Both extremes in one aggregate row.
SELECT MIN(unit_price) AS lowest_price, MAX(unit_price) AS highest_price FROM products;
-- 036 Include active accounts only.
USE banking_system;
SELECT SUM(balance) AS active_balance_total FROM accounts WHERE status = 'active';
-- 037 Average faculty pay.
USE university_management;
SELECT AVG(salary) AS average_salary FROM instructors;
-- 038 Maximum quantity on any order line.
USE ecommerce;
SELECT MAX(quantity) AS largest_line_quantity FROM order_items;
-- 039 Count only delivered orders.
SELECT COUNT(*) AS delivered_order_count FROM orders WHERE status = 'delivered';
-- 040 Sum fees for completed appointments only.
USE hospital_management;
SELECT SUM(fee) AS completed_fees FROM appointments WHERE status = 'completed';
-- 041 A member with multiple loans is counted once.
USE library_management;
SELECT COUNT(DISTINCT member_id) AS distinct_borrowers FROM loans;
-- 042 AVG naturally ignores NULL grades.
USE university_management;
SELECT ROUND(AVG(grade), 1) AS average_grade FROM enrollments;
-- 043 Sum project budgets.
USE employee_management;
SELECT SUM(budget) AS total_project_budget FROM projects;
-- 044 Inventory value uses stored unit price times stock.
USE ecommerce;
SELECT SUM(unit_price * stock_quantity) AS inventory_value FROM products;
