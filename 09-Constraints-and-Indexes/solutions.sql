USE ecommerce;
-- 117 The catalog exposes unique constraints as unique indexes.
SELECT index_name, non_unique, column_name FROM information_schema.statistics
WHERE table_schema = DATABASE() AND table_name = 'products'
ORDER BY index_name, seq_in_index;
-- 118 Show foreign-key columns and their targets.
USE university_management;
SELECT table_name, column_name, referenced_table_name, referenced_column_name
FROM information_schema.key_column_usage
WHERE table_schema = DATABASE() AND referenced_table_name IS NOT NULL
ORDER BY table_name, constraint_name, ordinal_position;
-- 119 Add a targeted lookup index (drop it before rerunning this DDL).
USE ecommerce;
CREATE INDEX idx_customers_city ON customers (city);
-- 120 Existing composite index starts with account_id then timestamp.
USE banking_system;
EXPLAIN SELECT transaction_id, transaction_date, amount
FROM transactions
WHERE account_id = 1 AND transaction_date >= '2024-01-01'
ORDER BY transaction_date;
-- 121 Report current email-column metadata; doctors has no email attribute.
USE hospital_management;
SELECT column_name FROM information_schema.columns
WHERE table_schema = DATABASE() AND table_name = 'doctors' AND column_name = 'email';
-- 122 Display check-constraint definitions for the project table.
USE employee_management;
SELECT tc.constraint_name, cc.check_clause
FROM information_schema.table_constraints AS tc
JOIN information_schema.check_constraints AS cc
  ON cc.constraint_schema = tc.constraint_schema
 AND cc.constraint_name = tc.constraint_name
WHERE tc.constraint_schema = DATABASE() AND tc.table_name = 'projects'
  AND tc.constraint_type = 'CHECK';
-- 123 Demonstrate two independently enforced data rules.
CREATE DATABASE IF NOT EXISTS sql_design_lab;
CREATE TABLE IF NOT EXISTS sql_design_lab.constrained_inventory (
  sku VARCHAR(30) NOT NULL UNIQUE,
  quantity INT NOT NULL CHECK (quantity > 0)
);
-- 124 Keep repeated city values and their frequencies.
USE ecommerce;
SELECT city, COUNT(*) AS customer_count FROM customers
WHERE city IS NOT NULL GROUP BY city HAVING COUNT(*) > 1 ORDER BY city;
-- 125 Index due-date filtering and returned-state lookup.
USE library_management;
CREATE INDEX idx_loans_returned_due ON loans (returned_on, due_on);
-- 126 EXPLAIN returns the optimizer's selected plan.
USE ecommerce;
EXPLAIN SELECT product_id, product_name FROM products WHERE category_id = 1;
-- 127 Column order supports queries by doctor and then datetime.
USE hospital_management;
CREATE INDEX idx_appointments_doctor_time ON appointments (doctor_id, appointment_at);
-- 128 SHOW INDEX includes the key columns and uniqueness metadata.
USE employee_management;
SHOW INDEX FROM employees;
