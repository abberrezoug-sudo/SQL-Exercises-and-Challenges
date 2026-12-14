USE ecommerce;
-- 171 EXPLAIN reports how MySQL plans the range and equality predicates.
EXPLAIN SELECT customer_id, created_at FROM customers
WHERE city = 'London' AND created_at >= '2024-01-01';
-- 172 A tuple cursor avoids scanning and skipping prior pages.
SELECT order_id, order_date, customer_id FROM orders
WHERE (order_date, order_id) < ('2024-06-12', 10)
ORDER BY order_date DESC, order_id DESC LIMIT 5;
-- 173 Conditional sums pivot statuses into separate monthly measures.
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
       SUM(CASE WHEN o.status = 'delivered' THEN oi.quantity * oi.unit_price ELSE 0 END) AS delivered_value,
       SUM(CASE WHEN o.status = 'cancelled' THEN oi.quantity * oi.unit_price ELSE 0 END) AS cancelled_value
FROM orders AS o JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m') ORDER BY sales_month;
-- 174 JSON_OBJECT constructs a valid JSON object per customer.
SELECT customer_id, JSON_OBJECT('id', customer_id, 'city', city) AS customer_summary
FROM customers ORDER BY customer_id;
-- 175 LAG provides the previous date for each customer's ordered history.
WITH history AS (
  SELECT customer_id, order_id, order_date,
         LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS previous_date
  FROM orders
)
SELECT customer_id, order_id, previous_date, order_date,
       DATEDIFF(order_date, previous_date) AS gap_days
FROM history WHERE previous_date IS NOT NULL
  AND DATEDIFF(order_date, previous_date) > 90;
-- 176 NOT EXISTS avoids the NULL trap of NOT IN.
SELECT c.customer_id, c.first_name, c.last_name FROM customers AS c
WHERE NOT EXISTS (
  SELECT 1 FROM orders AS o JOIN payments AS p ON p.order_id = o.order_id
  WHERE o.customer_id = c.customer_id
);
-- 177 DENSE_RANK keeps ties at the second salary rank.
USE employee_management;
WITH ranked AS (
  SELECT employee_id, first_name, last_name, department_id, salary,
         DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS salary_rank
  FROM employees
)
SELECT employee_id, first_name, last_name, department_id, salary, salary_rank
FROM ranked WHERE salary_rank <= 2 ORDER BY department_id, salary_rank;
-- 178 Only deposits and withdrawals contribute to net flow.
USE banking_system;
SELECT account_id, DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
       SUM(CASE WHEN transaction_type = 'deposit' THEN amount
                WHEN transaction_type = 'withdrawal' THEN -amount ELSE 0 END) AS net_flow
FROM transactions
GROUP BY account_id, DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY account_id, transaction_month;
-- 179 Strictly ordered appointment IDs avoid duplicate and self-pairs.
USE hospital_management;
SELECT a1.doctor_id, a1.appointment_id AS appointment_one,
       a2.appointment_id AS appointment_two, DATE(a1.appointment_at) AS appointment_day
FROM appointments AS a1 JOIN appointments AS a2
  ON a1.doctor_id = a2.doctor_id
 AND DATE(a1.appointment_at) = DATE(a2.appointment_at)
 AND a1.appointment_id < a2.appointment_id;
-- 180 Group names, returning only repeated combinations.
USE university_management;
SELECT first_name, last_name, COUNT(*) AS occurrences
FROM students GROUP BY first_name, last_name HAVING COUNT(*) > 1;
-- 181 ROLLBACK TO removes changes after the savepoint.
USE employee_management;
START TRANSACTION;
UPDATE employees SET salary = salary + 100 WHERE employee_id = 2;
SAVEPOINT after_first_raise;
UPDATE employees SET salary = salary + 100 WHERE employee_id = 3;
ROLLBACK TO SAVEPOINT after_first_raise;
SELECT employee_id, salary FROM employees WHERE employee_id IN (2, 3) ORDER BY employee_id;
ROLLBACK;
-- 182 The order_id-leading primary key supports this equality lookup.
USE ecommerce;
EXPLAIN SELECT product_id, quantity, unit_price
FROM order_items WHERE order_id = 1;
