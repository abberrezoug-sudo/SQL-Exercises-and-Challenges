# Grouping and HAVING — Exercises 045–058

Use the named database for each prompt.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 045 — Customers by city (Intermediate) | E-Commerce: count customers in each city, including unknown city values. Concepts: `GROUP BY`. | One row per city. |
| 046 — Average price by category (Intermediate) | E-Commerce: show average price per category. Concepts: join, grouping, `AVG`. | One row per category. |
| 047 — Students per department (Intermediate) | University: include departments with zero students. Concepts: left join, grouped count. | Every department with count. |
| 048 — Orders by month (Intermediate) | E-Commerce: count orders in each calendar month. Concepts: date grouping. | Month label and order count. |
| 049 — Revenue by order status (Intermediate) | E-Commerce: compute line-item value by order status. Concepts: multi-table grouping. | One total per status with items. |
| 050 — Borrow count per book (Intermediate) | Library: count loans for each title, including never-loaned books. Concepts: outer join. | Every book and loan count. |
| 051 — Categories with at least three products (Intermediate) | E-Commerce: show product counts for categories containing at least 3 products. Concepts: `HAVING`. | Qualifying category groups only. |
| 052 — Departments with three or more students (Intermediate) | University: group assigned students by department and retain counts >= 3. Concepts: `HAVING`. | Departments meeting threshold. |
| 053 — Repeat customers by order count (Intermediate) | E-Commerce: return customers with at least two orders. Concepts: group and filter aggregate. | Customer ID and count. |
| 054 — Monthly delivered revenue (Intermediate) | E-Commerce: calculate delivered line revenue per year-month. Concepts: conditional filtering, grouping. | One row per month containing delivered sales. |
| 055 — Doctor workload (Intermediate) | Hospital: count appointments by doctor and status. Concepts: multiple grouping keys. | Doctor/status combinations. |
| 056 — Average grade per course (Intermediate) | University: return course code and average grade. Concepts: aggregate joins. | One row per course with enrollments. |
| 057 — Department payroll over threshold (Intermediate) | Employee: department salary sum above 250000. Concepts: `HAVING SUM`. | Qualifying departments and payroll. |
| 058 — Payment methods with at least three payments (Intermediate) | E-Commerce: group payments by method and retain count >= 3. Concepts: `HAVING COUNT`. | Method and payment count. |
