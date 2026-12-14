# Views and Procedures — Exercises 129–140

Use the named database for each prompt. Stored-program solutions are written for the MySQL command-line client.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 129 — Create customer order totals view (Advanced) | E-Commerce: create a view with one row per customer and order count. Concepts: `CREATE VIEW`, aggregation. | View exposes customer ID and count, including zero-order customers. |
| 130 — Query the order totals view (Advanced) | E-Commerce: return customers with at least two orders from the view. Concepts: view reuse. | Repeat customers and their counts. |
| 131 — Create product sales view (Advanced) | E-Commerce: create one row per product with units sold across all order lines. Concepts: view, outer join, aggregation. | Every product, including unsold products. |
| 132 — Hide customer contact details (Advanced) | E-Commerce: create a view exposing customer ID, full name, and city but not email. Concepts: projection view. | Contact-safe customer listing. |
| 133 — Create overdue loans view (Advanced) | Library: define unreturned loans whose due date is before today. Concepts: view, date predicate. | Current overdue loans. |
| 134 — Create department payroll view (Advanced) | Employee: define department-level headcount and average salary. Concepts: grouped view. | One row per department with employees. |
| 135 — Create a product lookup procedure (Advanced) | E-Commerce: procedure accepts category ID and returns active products in that category. Concepts: input parameter, stored procedure. | Result set ordered by product name. |
| 136 — Run the product lookup procedure (Advanced) | E-Commerce: call the procedure for category 1. Concepts: `CALL`. | Active electronics product rows. |
| 137 — Create a customer order count procedure (Advanced) | E-Commerce: accept a customer ID and return their order count, including zero. Concepts: procedure parameter, scalar result. | One result row with count. |
| 138 — Inspect stored procedures (Advanced) | E-Commerce: list procedures in the current database. Concepts: `INFORMATION_SCHEMA.ROUTINES`. | Routine name and type. |
| 139 — Replace a view with an explicit security context (Advanced) | University: create or replace a view of course code and department name using invoker security. Concepts: view options, join. | View queries course/department names. |
| 140 — Compare view definition metadata (Advanced) | Employee: inspect definitions of views in the schema. Concepts: `INFORMATION_SCHEMA.VIEWS`. | View name and SQL definition. |
