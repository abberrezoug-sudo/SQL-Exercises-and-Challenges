# Joins — Exercises 059–076

Use the named database for each prompt.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 059 — Student departments (Intermediate) | University: list each student with their department name. Concepts: `INNER JOIN`. | Students with assigned departments only. |
| 060 — Course instructors (Intermediate) | University: list course code and instructor full name; retain unassigned courses. Concepts: `LEFT JOIN`. | Every course; instructor fields may be NULL. |
| 061 — Customers and orders (Intermediate) | E-Commerce: list each customer and their order IDs, including customers with none. Concepts: `LEFT JOIN`. | Every customer; unmatched order IDs are NULL. |
| 062 — Department employee directory (Intermediate) | Employee: list employee names and department names. Concepts: `INNER JOIN`. | One row per employee. |
| 063 — Enrollment transcript (Intermediate) | University: student, course, semester, and grade. Concepts: multiple joins. | One row per enrollment. |
| 064 — Order line detail (Intermediate) | E-Commerce: order date, customer name, product, quantity, and extended line value. Concepts: multi-table joins. | One row per order line. |
| 065 — Book authors (Intermediate) | Library: show title and each author. Concepts: many-to-many bridge table. | One row per book-author link. |
| 066 — Appointments with patient and doctor (Intermediate) | Hospital: show appointment time, both names, and status. Concepts: multiple joins. | One row per appointment. |
| 067 — Employee and manager (Intermediate) | Employee: list employees with manager name; preserve top-level employees. Concepts: self join, left join. | Every employee with optional manager. |
| 068 — Customers who have paid (Intermediate) | E-Commerce: list customer name, order, and payment amount. Concepts: joins across 3 tables. | Paid orders linked to their customers. |
| 069 — Account activity (Intermediate) | Banking: list customer, account type, and transaction amount/date. Concepts: 3-table join. | One row per transaction on an account. |
| 070 — Courses and student counts (Intermediate) | University: show every course and the number of enrolled students, including zero. Concepts: left join, `COUNT`. | One row per course. |
| 071 — Unborrowed books (Intermediate) | Library: find books with no loan record. Concepts: anti-join. | Books never borrowed. |
| 072 — Employees without projects (Intermediate) | Employee: list employees without project assignments. Concepts: outer join, NULL test. | Unassigned employees. |
| 073 — Products with category and units sold (Intermediate) | E-Commerce: include every product and total units on non-cancelled orders. Concepts: joins, conditional aggregate. | All products, zero when unsold. |
| 074 — Right join orientation (Intermediate) | University: use `RIGHT JOIN` to show all departments and their students. Concepts: right outer join. | Every department, including empty departments. |
| 075 — Pair colleagues in a department (Intermediate) | Employee: list unique pairs of employees sharing a department, excluding self-pairs. Concepts: self join, inequality. | One row per unordered colleague pair. |
| 076 — Appointment revenue by specialty (Intermediate) | Hospital: report completed appointment fees per specialty, including specialties with no completed visit. Concepts: left joins, filtered aggregation. | One row per specialty. |
