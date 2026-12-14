# Aggregate Functions — Exercises 031–044

Use the named database for each prompt.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 031 — Count registered customers (Intermediate) | E-Commerce: count all customers. Concepts: `COUNT(*)`. | One total-customer value. |
| 032 — Count non-null student departments (Intermediate) | University: count students with a department. Concepts: `COUNT(column)`, nulls. | One count excluding NULL. |
| 033 — Total item units sold (Intermediate) | E-Commerce: sum order-item quantities. Concepts: `SUM`. | One total quantity. |
| 034 — Average product price (Intermediate) | E-Commerce: average all product prices, rounded to 2 decimals. Concepts: `AVG`, `ROUND`. | One rounded average. |
| 035 — Cheapest and priciest products (Intermediate) | E-Commerce: return minimum and maximum list prices. Concepts: `MIN`, `MAX`. | One row with two price bounds. |
| 036 — Total account balances (Intermediate) | Banking: sum balances for active accounts. Concepts: `SUM`, `WHERE`. | One active-balance total. |
| 037 — Average instructor salary (Intermediate) | University: calculate the mean instructor salary. Concepts: `AVG`. | One scalar salary average. |
| 038 — Largest order item quantity (Intermediate) | E-Commerce: find maximum quantity on a line item. Concepts: `MAX`. | One largest line quantity. |
| 039 — Count delivered orders (Intermediate) | E-Commerce: count delivered orders. Concepts: filtered count. | One order count. |
| 040 — Total completed appointment fees (Intermediate) | Hospital: sum fees for completed appointments. Concepts: `SUM`, filter. | One fee total. |
| 041 — Distinct borrowing members (Intermediate) | Library: count members who have ever borrowed a book. Concepts: `COUNT(DISTINCT ...)`. | Number of unique borrowers. |
| 042 — Average grade excluding missing grades (Intermediate) | University: average recorded grades, rounded to 1 decimal. Concepts: aggregate null handling. | One numeric average. |
| 043 — Total project budgets (Intermediate) | Employee: sum all project budgets. Concepts: `SUM`. | One budget total. |
| 044 — Current stock value (Intermediate) | E-Commerce: calculate sum of price times stock across products. Concepts: aggregate expression. | One inventory value. |
