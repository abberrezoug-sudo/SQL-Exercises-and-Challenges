USE ecommerce;
-- 045 Group each customer city.
SELECT city, COUNT(*) AS customer_count FROM customers GROUP BY city ORDER BY city;
-- 046 Join category labels before calculating category averages.
SELECT c.category_name, ROUND(AVG(p.unit_price), 2) AS average_price
FROM categories AS c JOIN products AS p ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name ORDER BY c.category_name;
-- 047 LEFT JOIN preserves departments with no students.
USE university_management;
SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM departments AS d LEFT JOIN students AS s ON s.department_id = d.department_id
GROUP BY d.department_id, d.department_name ORDER BY d.department_name;
-- 048 YEAR_MONTH creates a sortable calendar-month key.
USE ecommerce;
SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month, COUNT(*) AS order_count
FROM orders GROUP BY DATE_FORMAT(order_date, '%Y-%m') ORDER BY order_month;
-- 049 Sum extended line value by order status.
SELECT o.status, SUM(oi.quantity * oi.unit_price) AS line_revenue
FROM orders AS o JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.status ORDER BY o.status;
-- 050 Count loan IDs, not nullable book columns, on the outer join.
USE library_management;
SELECT b.title, COUNT(l.loan_id) AS loan_count
FROM books AS b LEFT JOIN loans AS l ON l.book_id = b.book_id
GROUP BY b.book_id, b.title ORDER BY b.title;
-- 051 HAVING filters the completed category groups.
USE ecommerce;
SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM categories AS c JOIN products AS p ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name HAVING COUNT(p.product_id) >= 3;
-- 052 Aggregate filter belongs in HAVING.
USE university_management;
SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM departments AS d JOIN students AS s ON s.department_id = d.department_id
GROUP BY d.department_id, d.department_name HAVING COUNT(*) >= 3;
-- 053 Two or more orders qualify as repeat customers.
USE ecommerce;
SELECT c.customer_id, c.first_name, c.last_name, COUNT(o.order_id) AS order_count
FROM customers AS c JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name HAVING COUNT(o.order_id) >= 2;
-- 054 Restrict delivered sales before grouping by month.
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
       SUM(oi.quantity * oi.unit_price) AS delivered_revenue
FROM orders AS o JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE o.status = 'delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m') ORDER BY sales_month;
-- 055 Each doctor may have several status groups.
USE hospital_management;
SELECT d.full_name, a.status, COUNT(*) AS appointment_count
FROM doctors AS d JOIN appointments AS a ON a.doctor_id = d.doctor_id
GROUP BY d.doctor_id, d.full_name, a.status ORDER BY d.full_name, a.status;
-- 056 Include only courses that have at least one recorded enrollment.
USE university_management;
SELECT c.course_code, AVG(e.grade) AS average_grade
FROM courses AS c JOIN enrollments AS e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_code ORDER BY c.course_code;
-- 057 Filter departments by the aggregate payroll.
USE employee_management;
SELECT d.department_name, SUM(e.salary) AS payroll
FROM departments AS d JOIN employees AS e ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name HAVING SUM(e.salary) > 250000;
-- 058 Filter payment-method groups by count.
USE ecommerce;
SELECT payment_method, COUNT(*) AS payment_count FROM payments
GROUP BY payment_method HAVING COUNT(*) >= 3 ORDER BY payment_method;
