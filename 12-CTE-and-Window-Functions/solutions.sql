USE university_management;
-- 151 Stable tiebreaker makes row numbering deterministic.
SELECT student_id, first_name, enrollment_date,
       ROW_NUMBER() OVER (ORDER BY enrollment_date, student_id) AS enrollment_row
FROM students;
-- 152 RANK leaves gaps after ties.
USE employee_management;
SELECT employee_id, first_name, salary,
       RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees ORDER BY salary_rank, employee_id;
-- 153 Partition restarts ranking for every category.
USE ecommerce;
SELECT p.product_name, c.category_name, p.unit_price,
       DENSE_RANK() OVER (PARTITION BY p.category_id ORDER BY p.unit_price DESC) AS price_rank
FROM products AS p JOIN categories AS c ON c.category_id = p.category_id
ORDER BY c.category_id, price_rank, p.product_id;
-- 154 First aggregate order lines, then calculate the ordered running total.
WITH order_totals AS (
  SELECT o.order_id, o.order_date, SUM(oi.quantity * oi.unit_price) AS revenue
  FROM orders AS o JOIN order_items AS oi ON oi.order_id = o.order_id
  WHERE o.status = 'delivered'
  GROUP BY o.order_id, o.order_date
)
SELECT order_id, order_date, revenue,
       SUM(revenue) OVER (ORDER BY order_date, order_id) AS running_revenue
FROM order_totals ORDER BY order_date, order_id;
-- 155 LAG reads the prior row in month order.
WITH monthly AS (
  SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
         SUM(oi.quantity * oi.unit_price) AS revenue
  FROM orders AS o JOIN order_items AS oi ON oi.order_id = o.order_id
  WHERE o.status = 'delivered'
  GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT sales_month, revenue,
       LAG(revenue) OVER (ORDER BY sales_month) AS prior_month_revenue
FROM monthly ORDER BY sales_month;
-- 156 The window is isolated by doctor.
USE hospital_management;
SELECT doctor_id, appointment_at,
       LAG(appointment_at) OVER (PARTITION BY doctor_id ORDER BY appointment_at) AS previous_appointment
FROM appointments ORDER BY doctor_id, appointment_at;
-- 157 Aggregate units before ranking products within their category.
USE ecommerce;
WITH product_sales AS (
  SELECT p.product_id, p.product_name, p.category_id, COALESCE(SUM(oi.quantity), 0) AS units_sold
  FROM products AS p LEFT JOIN order_items AS oi ON oi.product_id = p.product_id
  GROUP BY p.product_id, p.product_name, p.category_id
), ranked AS (
  SELECT product_sales.*,
         ROW_NUMBER() OVER (PARTITION BY category_id ORDER BY units_sold DESC, product_id) AS category_position
  FROM product_sales
)
SELECT product_name, category_id, units_sold, category_position
FROM ranked WHERE category_position <= 2 ORDER BY category_id, category_position;
-- 158 One grouped total per order is ranked with ties preserved.
WITH order_totals AS (
  SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_total
  FROM orders AS o JOIN order_items AS oi ON oi.order_id = o.order_id
  GROUP BY o.order_id
)
SELECT order_id, order_total, RANK() OVER (ORDER BY order_total DESC) AS total_rank
FROM order_totals ORDER BY total_rank, order_id;
-- 159 Convert withdrawals to negative amounts before windowing.
USE banking_system;
SELECT account_id, transaction_date, transaction_type,
       CASE WHEN transaction_type = 'withdrawal' THEN -amount ELSE amount END AS net_change,
       SUM(CASE WHEN transaction_type = 'withdrawal' THEN -amount ELSE amount END)
         OVER (PARTITION BY account_id ORDER BY transaction_date, transaction_id) AS running_net_change
FROM transactions WHERE account_id = 1 ORDER BY transaction_date, transaction_id;
-- 160 CTE isolates course averages from the overall benchmark.
USE university_management;
WITH course_averages AS (
  SELECT c.course_id, c.course_code, AVG(e.grade) AS average_grade
  FROM courses AS c JOIN enrollments AS e ON e.course_id = c.course_id
  GROUP BY c.course_id, c.course_code
)
SELECT course_code, average_grade FROM course_averages
WHERE average_grade > (SELECT AVG(grade) FROM enrollments) ORDER BY average_grade DESC;
-- 161 Recursion follows direct reports down from employees without managers.
USE employee_management;
WITH RECURSIVE org AS (
  SELECT employee_id, manager_id, first_name, last_name, 0 AS depth
  FROM employees WHERE manager_id IS NULL
  UNION ALL
  SELECT e.employee_id, e.manager_id, e.first_name, e.last_name, org.depth + 1
  FROM employees AS e JOIN org ON e.manager_id = org.employee_id
)
SELECT employee_id, manager_id, first_name, last_name, depth
FROM org ORDER BY depth, manager_id, employee_id;
-- 162 The recursive member advances one day until seven rows are produced.
WITH RECURSIVE calendar_days AS (
  SELECT CURRENT_DATE - INTERVAL 6 DAY AS calendar_date
  UNION ALL
  SELECT calendar_date + INTERVAL 1 DAY
  FROM calendar_days WHERE calendar_date < CURRENT_DATE
)
SELECT calendar_date FROM calendar_days ORDER BY calendar_date;
-- 163 Rank categories after calculating revenue at month/category grain.
USE ecommerce;
WITH category_month AS (
  SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
         p.category_id, SUM(oi.quantity * oi.unit_price) AS revenue
  FROM orders AS o JOIN order_items AS oi ON oi.order_id = o.order_id
  JOIN products AS p ON p.product_id = oi.product_id
  WHERE o.status = 'delivered'
  GROUP BY DATE_FORMAT(o.order_date, '%Y-%m'), p.category_id
), ranked AS (
  SELECT category_month.*,
         RANK() OVER (PARTITION BY sales_month ORDER BY revenue DESC) AS month_rank
  FROM category_month
)
SELECT sales_month, category_id, revenue, month_rank
FROM ranked ORDER BY sales_month, month_rank;
-- 164 NTILE distributes rows as evenly as possible in each course.
USE university_management;
SELECT course_id, student_id, grade,
       NTILE(4) OVER (PARTITION BY course_id ORDER BY grade) AS grade_quartile
FROM enrollments WHERE grade IS NOT NULL ORDER BY course_id, grade;
-- 165 PERCENT_RANK measures relative position, including tied values.
USE employee_management;
SELECT employee_id, salary,
       PERCENT_RANK() OVER (ORDER BY salary) AS salary_percentile
FROM employees ORDER BY salary;
-- 166 Two ordinal directions identify first and latest order dates.
USE ecommerce;
WITH numbered AS (
  SELECT customer_id, order_id, order_date,
         ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS first_n,
         ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date DESC, order_id DESC) AS last_n
  FROM orders
)
SELECT customer_id,
       MAX(CASE WHEN first_n = 1 THEN order_date END) AS first_order_date,
       MAX(CASE WHEN last_n = 1 THEN order_date END) AS latest_order_date
FROM numbered GROUP BY customer_id ORDER BY customer_id;
-- 167 LEAD exposes the following order in each customer's chronology.
SELECT customer_id, order_id, order_date,
       LEAD(order_date) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS next_order_date,
       DATEDIFF(LEAD(order_date) OVER (PARTITION BY customer_id ORDER BY order_date, order_id), order_date) AS days_to_next
FROM orders ORDER BY customer_id, order_date, order_id;
-- 168 Explicit ROWS frame counts loans through the current ordered row.
USE library_management;
SELECT loan_id, borrowed_on,
       COUNT(*) OVER (ORDER BY borrowed_on, loan_id ROWS UNBOUNDED PRECEDING) AS cumulative_loans
FROM loans ORDER BY borrowed_on, loan_id;
-- 169 The frame covers the current and previous two available month rows.
USE ecommerce;
WITH monthly AS (
  SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
         SUM(oi.quantity * oi.unit_price) AS revenue
  FROM orders AS o JOIN order_items AS oi ON oi.order_id = o.order_id
  WHERE o.status = 'delivered'
  GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT sales_month, revenue,
       AVG(revenue) OVER (ORDER BY sales_month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_avg_3_months
FROM monthly ORDER BY sales_month;
-- 170 SUM OVER returns the company payroll denominator on each row.
USE employee_management;
WITH payroll AS (
  SELECT d.department_id, d.department_name, SUM(e.salary) AS department_payroll
  FROM departments AS d JOIN employees AS e ON e.department_id = d.department_id
  GROUP BY d.department_id, d.department_name
)
SELECT department_name, department_payroll,
       ROUND(100 * department_payroll / SUM(department_payroll) OVER (), 2) AS payroll_percent
FROM payroll ORDER BY department_id;
