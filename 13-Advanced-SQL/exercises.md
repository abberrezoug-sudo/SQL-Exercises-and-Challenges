# Advanced SQL — Exercises 171–182

Use the named database for each prompt.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 171 — Explain a selective customer search (Expert) | E-Commerce: inspect a city plus created-date range query. Concepts: `EXPLAIN`, selectivity. | Optimizer plan; compare estimated rows and access type. |
| 172 — Keyset-page recent orders (Expert) | E-Commerce: fetch the next 5 orders after a given `(order_date, order_id)` cursor. Concepts: keyset pagination. | Five rows after the cursor in stable descending order. |
| 173 — Conditional revenue pivot by status (Expert) | E-Commerce: produce one row per order month and separate delivered/cancelled line value columns. Concepts: conditional aggregation. | Monthly status columns with zero where absent. |
| 174 — JSON customer summary (Expert) | E-Commerce: return each customer with a JSON object containing ID and city. Concepts: `JSON_OBJECT`. | Valid JSON value per customer. |
| 175 — Find gaps between customer orders (Expert) | E-Commerce: identify customer order pairs more than 90 days apart. Concepts: `LAG`, date arithmetic. | Previous/current order pair and day gap. |
| 176 — Anti-join without `NOT IN` (Expert) | E-Commerce: find customers with no payment on any order. Concepts: `NOT EXISTS`, NULL-safe anti-join. | Customers with no matching payment. |
| 177 — Rank salaries and retain top two per department (Expert) | Employee: return up to two highest-paid employees in each department. Concepts: CTE, `DENSE_RANK`. | Top salary ranks including ties. |
| 178 — Transaction net flow by month (Expert) | Banking: monthly deposits less withdrawals per account; transfers count as zero net flow. Concepts: conditional aggregation, date bucketing. | Account/month net flow. |
| 179 — Find same-day appointments per doctor (Expert) | Hospital: find same-doctor appointments on the same calendar date. Concepts: self join, temporal comparison. | Distinct appointment pairs that share a day. |
| 180 — Identify duplicate names (Expert) | University: report student first/last-name combinations occurring more than once. Concepts: duplicate detection, `GROUP BY`, `HAVING`. | Duplicate name groups; empty if none. |
| 181 — Use a savepoint for a partial update (Expert) | Employee: update salary for one employee, set a savepoint, change another, roll back to the savepoint, then roll back all. Concepts: savepoints. | First update remains until final rollback; second is undone at savepoint. |
| 182 — Compare actual and estimated query access (Expert) | E-Commerce: inspect the execution plan for order items of one order and explain why the composite PK can serve it. Concepts: `EXPLAIN`, key design. | Plan identifies an indexed order lookup. |
