USE university_management;
-- 059 Students with a known department.
SELECT s.student_id, s.first_name, s.last_name, d.department_name
FROM students AS s JOIN departments AS d ON d.department_id = s.department_id
ORDER BY s.student_id;
-- 060 Keep courses even when no instructor is assigned.
SELECT c.course_code, c.course_name, CONCAT(i.first_name, ' ', i.last_name) AS instructor
FROM courses AS c LEFT JOIN instructors AS i ON i.instructor_id = c.instructor_id
ORDER BY c.course_id;
-- 061 Preserve customers with no orders.
USE ecommerce;
SELECT c.customer_id, c.first_name, c.last_name, o.order_id
FROM customers AS c LEFT JOIN orders AS o ON o.customer_id = c.customer_id
ORDER BY c.customer_id, o.order_id;
-- 062 Attach department labels to employees.
USE employee_management;
SELECT e.employee_id, e.first_name, e.last_name, d.department_name
FROM employees AS e JOIN departments AS d ON d.department_id = e.department_id;
-- 063 Resolve both foreign keys to descriptive names.
USE university_management;
SELECT s.first_name, s.last_name, c.course_code, e.semester, e.grade
FROM enrollments AS e JOIN students AS s ON s.student_id = e.student_id
JOIN courses AS c ON c.course_id = e.course_id
ORDER BY s.student_id, e.semester, c.course_code;
-- 064 Extended value is quantity times the captured unit price.
USE ecommerce;
SELECT o.order_id, o.order_date, c.first_name, c.last_name, p.product_name,
       oi.quantity, oi.quantity * oi.unit_price AS line_total
FROM orders AS o JOIN customers AS c ON c.customer_id = o.customer_id
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN products AS p ON p.product_id = oi.product_id
ORDER BY o.order_id, p.product_id;
-- 065 Resolve the many-to-many book-author relationship.
USE library_management;
SELECT b.title, a.author_name FROM books AS b
JOIN book_authors AS ba ON ba.book_id = b.book_id
JOIN authors AS a ON a.author_id = ba.author_id ORDER BY b.title;
-- 066 Each appointment links one patient and one doctor.
USE hospital_management;
SELECT a.appointment_at, p.full_name AS patient, d.full_name AS doctor, a.status
FROM appointments AS a JOIN patients AS p ON p.patient_id = a.patient_id
JOIN doctors AS d ON d.doctor_id = a.doctor_id ORDER BY a.appointment_at;
-- 067 Self-join employees to their manager, retaining roots.
USE employee_management;
SELECT e.first_name, e.last_name, CONCAT(m.first_name, ' ', m.last_name) AS manager
FROM employees AS e LEFT JOIN employees AS m ON m.employee_id = e.manager_id
ORDER BY e.employee_id;
-- 068 Only orders with a payment appear.
USE ecommerce;
SELECT c.first_name, c.last_name, o.order_id, p.amount
FROM customers AS c JOIN orders AS o ON o.customer_id = c.customer_id
JOIN payments AS p ON p.order_id = o.order_id ORDER BY o.order_id;
-- 069 Follow account ownership to the ledger.
USE banking_system;
SELECT c.full_name, a.account_type, t.transaction_date, t.amount
FROM customers AS c JOIN accounts AS a ON a.customer_id = c.customer_id
JOIN transactions AS t ON t.account_id = a.account_id ORDER BY t.transaction_date;
-- 070 Count child keys so empty courses show as zero.
USE university_management;
SELECT c.course_code, COUNT(e.enrollment_id) AS student_count
FROM courses AS c LEFT JOIN enrollments AS e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_code ORDER BY c.course_code;
-- 071 A NULL child key identifies unmatched books.
USE library_management;
SELECT b.book_id, b.title FROM books AS b
LEFT JOIN loans AS l ON l.book_id = b.book_id WHERE l.loan_id IS NULL;
-- 072 No bridge-table row means the employee has no assignment.
USE employee_management;
SELECT e.employee_id, e.first_name, e.last_name FROM employees AS e
LEFT JOIN project_assignments AS pa ON pa.employee_id = e.employee_id
WHERE pa.project_id IS NULL;
-- 073 Aggregate first by product while preserving the full catalogue.
USE ecommerce;
SELECT p.product_name,
       COALESCE(SUM(CASE WHEN o.status <> 'cancelled' THEN oi.quantity ELSE 0 END), 0) AS units_sold
FROM products AS p LEFT JOIN order_items AS oi ON oi.product_id = p.product_id
LEFT JOIN orders AS o ON o.order_id = oi.order_id
GROUP BY p.product_id, p.product_name ORDER BY p.product_id;
-- 074 RIGHT JOIN retains all rows from departments.
USE university_management;
SELECT d.department_name, s.student_id, s.first_name
FROM students AS s RIGHT JOIN departments AS d ON d.department_id = s.department_id
ORDER BY d.department_id, s.student_id;
-- 075 ID inequality emits each pair once and excludes self-pairs.
USE employee_management;
SELECT d.department_name, e1.first_name AS colleague_one, e2.first_name AS colleague_two
FROM employees AS e1 JOIN employees AS e2
  ON e1.department_id = e2.department_id AND e1.employee_id < e2.employee_id
JOIN departments AS d ON d.department_id = e1.department_id
ORDER BY d.department_id, e1.employee_id, e2.employee_id;
-- 076 Put the completion predicate in ON to keep specialties with zero matches.
USE hospital_management;
SELECT d.specialty, COALESCE(SUM(a.fee), 0) AS completed_fees
FROM doctors AS d LEFT JOIN appointments AS a
  ON a.doctor_id = d.doctor_id AND a.status = 'completed'
GROUP BY d.specialty ORDER BY d.specialty;
