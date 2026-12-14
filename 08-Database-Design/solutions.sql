CREATE DATABASE IF NOT EXISTS sql_design_lab;
USE sql_design_lab;

-- 107 Orders own a customer reference; customers do not repeat order fields.
CREATE TABLE IF NOT EXISTS design_customers (
  customer_id INT PRIMARY KEY,
  email VARCHAR(160) NOT NULL UNIQUE
);
CREATE TABLE IF NOT EXISTS design_orders (
  order_id INT PRIMARY KEY,
  customer_id INT NOT NULL,
  ordered_on DATE NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES design_customers(customer_id)
);
-- 108 Store each category label once and reference its key from products.
CREATE TABLE IF NOT EXISTS design_categories (
  category_id INT PRIMARY KEY,
  category_name VARCHAR(80) NOT NULL UNIQUE
);
CREATE TABLE IF NOT EXISTS design_products (
  product_id INT PRIMARY KEY,
  category_id INT NOT NULL,
  product_name VARCHAR(120) NOT NULL,
  FOREIGN KEY (category_id) REFERENCES design_categories(category_id)
);
-- 109 A composite key prevents duplicate author-book links.
CREATE TABLE IF NOT EXISTS design_authors (
  author_id INT PRIMARY KEY,
  author_name VARCHAR(120) NOT NULL
);
CREATE TABLE IF NOT EXISTS design_books (
  book_id INT PRIMARY KEY,
  title VARCHAR(180) NOT NULL
);
CREATE TABLE IF NOT EXISTS design_book_authors (
  book_id INT NOT NULL,
  author_id INT NOT NULL,
  PRIMARY KEY (book_id, author_id),
  FOREIGN KEY (book_id) REFERENCES design_books(book_id),
  FOREIGN KEY (author_id) REFERENCES design_authors(author_id)
);
-- 110 The unique triple represents one student's registration in a course-term.
CREATE TABLE IF NOT EXISTS design_students (
  student_id INT PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL
);
CREATE TABLE IF NOT EXISTS design_courses (
  course_id INT PRIMARY KEY,
  course_code VARCHAR(12) NOT NULL UNIQUE
);
CREATE TABLE IF NOT EXISTS design_enrollments (
  student_id INT NOT NULL,
  course_id INT NOT NULL,
  semester VARCHAR(20) NOT NULL,
  grade DECIMAL(5,2),
  PRIMARY KEY (student_id, course_id, semester),
  FOREIGN KEY (student_id) REFERENCES design_students(student_id),
  FOREIGN KEY (course_id) REFERENCES design_courses(course_id),
  CHECK (grade IS NULL OR grade BETWEEN 0 AND 100)
);
-- 111 The nullable manager is another employee's key.
CREATE TABLE IF NOT EXISTS design_employees (
  employee_id INT PRIMARY KEY,
  manager_id INT NULL,
  full_name VARCHAR(120) NOT NULL,
  FOREIGN KEY (manager_id) REFERENCES design_employees(employee_id)
);
-- 112 Fixed-point storage avoids binary floating-point money rounding.
CREATE TABLE IF NOT EXISTS design_invoices (
  invoice_id INT PRIMARY KEY,
  amount DECIMAL(12,2) NOT NULL CHECK (amount >= 0),
  issued_on DATE NOT NULL,
  paid_on DATE NULL,
  CHECK (paid_on IS NULL OR paid_on >= issued_on)
);
-- 113 Enumerate the finite lifecycle and reject negative fees.
CREATE TABLE IF NOT EXISTS design_appointments (
  appointment_id INT PRIMARY KEY,
  status ENUM('scheduled','completed','cancelled') NOT NULL,
  fee DECIMAL(8,2) NOT NULL CHECK (fee >= 0)
);
-- 114 Relationship-specific values belong on the bridge.
CREATE TABLE IF NOT EXISTS design_projects (
  project_id INT PRIMARY KEY,
  project_name VARCHAR(120) NOT NULL UNIQUE
);
CREATE TABLE IF NOT EXISTS design_assignments (
  employee_id INT NOT NULL,
  project_id INT NOT NULL,
  hours_per_week DECIMAL(4,1) NOT NULL CHECK (hours_per_week BETWEEN 0 AND 80),
  PRIMARY KEY (employee_id, project_id),
  FOREIGN KEY (employee_id) REFERENCES design_employees(employee_id),
  FOREIGN KEY (project_id) REFERENCES design_projects(project_id)
);
-- 115 A bridge enables multiple categories per product without repeating columns.
CREATE TABLE IF NOT EXISTS design_product_categories (
  product_id INT NOT NULL,
  category_id INT NOT NULL,
  PRIMARY KEY (product_id, category_id),
  FOREIGN KEY (product_id) REFERENCES design_products(product_id),
  FOREIGN KEY (category_id) REFERENCES design_categories(category_id)
);
-- 116 Metadata reports FK constraints owned by employee_management.
SELECT table_name, constraint_name, column_name, referenced_table_name,
       referenced_column_name
FROM information_schema.key_column_usage
WHERE constraint_schema = 'employee_management'
  AND referenced_table_name IS NOT NULL
ORDER BY table_name, constraint_name;
