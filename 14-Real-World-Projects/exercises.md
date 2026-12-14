# Real-World Projects — Exercises 183–192

These business questions use the E-Commerce sample unless a different database is named.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 183 — Top-selling products (Expert) | Rank products by units on delivered orders, including unsold items. Concepts: outer joins, aggregate ranking. | Product, units sold, sales rank. |
| 184 — Monthly recognized revenue (Expert) | Calculate delivered order revenue by month from line snapshots. Concepts: date bucketing, line extension. | Month and revenue. |
| 185 — Inactive customers (Expert) | Find customers with no delivered order in the last 180 days relative to the newest sample order. Concepts: correlated anti-existence, relative date cutoff. | Customer and most recent delivered order (if any). |
| 186 — Customers who never placed an order (Expert) | Identify customers without any order, including cancelled orders in the definition of an order. Concepts: `NOT EXISTS`. | Customer contact row. |
| 187 — Customer lifetime value (Expert) | Sum delivered order-line value by customer and include customers with zero delivered sales. Concepts: left join, conditional aggregation. | One value per customer. |
| 188 — Employees above department average (Expert) | Employee: find employees earning above their own department average. Concepts: correlated aggregate. | Above-average employee and department. |
| 189 — Duplicate email audit (Expert) | E-Commerce: report duplicate email values and counts. Concepts: data-quality grouping. | Duplicate values only; empty for current unique data. |
| 190 — Running delivered revenue by order (Expert) | Compute delivered order totals and a chronological cumulative revenue series. Concepts: CTE, window sum. | Order timeline and cumulative value. |
| 191 — Rank products within category (Expert) | Rank by list price within each category, including ties. Concepts: `DENSE_RANK`, partition. | Product, category, price rank. |
| 192 — Customer purchasing behavior (Expert) | Classify customers as one-time, repeat, or no delivered orders and report delivered order count and spend. Concepts: conditional aggregation, `CASE`. | One behavior segment per customer. |
