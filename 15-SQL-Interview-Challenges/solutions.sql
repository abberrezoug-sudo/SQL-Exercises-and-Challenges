USE employee_management;
-- 193 DENSE_RANK defines the second distinct salary level.
WITH ranked AS (
  SELECT employee_id, first_name, last_name, salary,
         DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank
  FROM employees
)
SELECT employee_id, first_name, last_name, salary
FROM ranked WHERE salary_rank = 2;
-- 194 Change the rank predicate to request another distinct salary level.
WITH ranked AS (
  SELECT employee_id, first_name, last_name, salary,
         DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank
  FROM employees
)
SELECT employee_id, first_name, last_name, salary
FROM ranked WHERE salary_rank = 3;
-- 195 RANK includes all tied departmental maximum earners.
WITH ranked AS (
  SELECT e.employee_id, e.first_name, e.last_name, e.department_id, e.salary,
         RANK() OVER (PARTITION BY e.department_id ORDER BY e.salary DESC) AS department_rank
  FROM employees AS e
)
SELECT employee_id, first_name, last_name, department_id, salary
FROM ranked WHERE department_rank = 1 ORDER BY department_id;
-- 196 Group at customer grain and retain exactly one order.
USE ecommerce;
SELECT c.customer_id, c.first_name, c.last_name, MIN(o.order_id) AS only_order_id
FROM customers AS c JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(o.order_id) = 1;
-- 197 Average the one or two middle ordered salaries.
USE employee_management;
WITH ordered AS (
  SELECT salary,
         ROW_NUMBER() OVER (ORDER BY salary) AS row_num,
         COUNT(*) OVER () AS row_count
  FROM employees
)
SELECT AVG(salary) AS median_salary FROM ordered
WHERE row_num IN (FLOOR((row_count + 1) / 2), FLOOR((row_count + 2) / 2));
-- 198 Find each consecutive gap, then retain its customer-level maximum.
USE ecommerce;
WITH gaps AS (
  SELECT customer_id, order_id, order_date,
         DATEDIFF(order_date, LAG(order_date) OVER
           (PARTITION BY customer_id ORDER BY order_date, order_id)) AS gap_days
  FROM orders
)
SELECT customer_id, MAX(gap_days) AS longest_gap_days
FROM gaps WHERE gap_days IS NOT NULL GROUP BY customer_id
ORDER BY longest_gap_days DESC, customer_id;
-- 199 No delivered line exists for the product.
SELECT p.product_id, p.product_name FROM products AS p
WHERE NOT EXISTS (
  SELECT 1 FROM order_items AS oi JOIN orders AS o ON o.order_id = oi.order_id
  WHERE oi.product_id = p.product_id AND o.status = 'delivered'
);
-- 200 Number rows inside each account's transaction history newest first.
USE banking_system;
WITH ranked AS (
  SELECT t.*,
         ROW_NUMBER() OVER (PARTITION BY account_id
                            ORDER BY transaction_date DESC, transaction_id DESC) AS recency_rank
  FROM transactions AS t
)
SELECT account_id, transaction_id, transaction_date, transaction_type, amount
FROM ranked WHERE recency_rank = 1 ORDER BY account_id;
