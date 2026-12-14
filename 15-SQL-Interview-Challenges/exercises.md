# SQL Interview Challenges — Exercises 193–200

These expert challenges use Employee Management or E-Commerce as indicated.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 193 — Second-highest distinct salary (Expert) | Employee: return the second-highest distinct salary, even if several people earn it. Concepts: `DENSE_RANK`, ties. | All employees at salary rank 2. |
| 194 — Nth-highest salary with parameter (Expert) | Employee: find employees at the third distinct salary rank. Concepts: window ranking. | All employees tied at rank 3. |
| 195 — Highest-paid employee per department (Expert) | Employee: return every employee tied for department maximum. Concepts: partitioned `RANK`. | Departmental top earners. |
| 196 — Customers with exactly one order (Expert) | E-Commerce: identify customers whose total order count is exactly one. Concepts: grouped join, `HAVING`. | Customer and one order ID. |
| 197 — Find the median salary (Expert) | Employee: compute median using ordered row numbers for even/odd counts. Concepts: window functions, median. | One median salary value. |
| 198 — Longest gap between customer orders (Expert) | E-Commerce: return each customer's largest gap between consecutive orders. Concepts: `LAG`, aggregate over derived rows. | Customers with at least two orders and their maximum gap. |
| 199 — Products never included in a delivered order (Expert) | E-Commerce: find products with no delivered order line. Concepts: correlated `NOT EXISTS`. | Products without delivered sales. |
| 200 — Most recent transaction per account (Expert) | Banking: return the latest transaction row for every account with transaction history. Concepts: `ROW_NUMBER`, partition. | One latest ledger row per account with a transaction. |
