# CTE and Window Functions — Exercises 151–170

Use the named database for each prompt. MySQL 8.0 is required.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 151 — Number students by enrollment date (Expert) | University: assign a sequential row number from earliest enrollment date, breaking ties by ID. Concepts: `ROW_NUMBER`. | Every student with stable ordinal. |
| 152 — Rank employees by salary (Expert) | Employee: rank employees from highest to lowest salary, preserving gaps for ties. Concepts: `RANK`. | Salary rank per employee. |
| 153 — Dense-rank products within category (Expert) | E-Commerce: rank prices high-to-low within each category with no gaps for ties. Concepts: `DENSE_RANK`, `PARTITION BY`. | Product, category, price, dense rank. |
| 154 — Running delivered revenue (Expert) | E-Commerce: calculate each delivered order's total and cumulative total by date. Concepts: CTE, running `SUM`. | One row per delivered order with running revenue. |
| 155 — Month-over-month revenue change (Expert) | E-Commerce: calculate delivered revenue by month and previous month's revenue. Concepts: CTE, `LAG`. | Monthly revenue and prior-month value. |
| 156 — Previous appointment per doctor (Expert) | Hospital: show each appointment and the previous appointment time for that doctor. Concepts: `LAG`, partition, ordering. | NULL previous value for each doctor's first visit. |
| 157 — Top two products per category (Expert) | E-Commerce: return at most two products per category ordered by units sold. Concepts: aggregate CTE, `ROW_NUMBER`. | Up to two ranked products per category. |
| 158 — Rank order totals with ties (Expert) | E-Commerce: rank orders by item total, retaining tied ranks. Concepts: aggregate, `RANK`. | Orders with total and rank. |
| 159 — Running account balance from transactions (Expert) | Banking: for account 1, calculate net movement and cumulative movement, treating withdrawals as negative. Concepts: `SUM OVER`. | Ordered ledger with running movement. |
| 160 — CTE for above-average courses (Expert) | University: define average grade per course in a CTE and return courses above the university-wide average. Concepts: CTE composition. | Course averages exceeding overall average. |
| 161 — Employee management hierarchy (Expert) | Employee: recursively list each employee below top-level managers with depth. Concepts: recursive CTE. | Root-to-descendant rows with level. |
| 162 — Generate a seven-day calendar (Expert) | Create dates from current date minus six days through today. Concepts: recursive CTE. | Exactly seven consecutive dates. |
| 163 — Rank monthly category revenue (Expert) | E-Commerce: calculate category revenue by month, then rank categories inside each month. Concepts: multiple CTEs, window rank. | Month/category revenue and rank. |
| 164 — Grade quartiles by course (Expert) | University: assign recorded grades into four buckets per course. Concepts: `NTILE`, partition. | One quartile value per graded enrollment. |
| 165 — Salary percentile position (Expert) | Employee: return each employee's salary percentile rank. Concepts: `PERCENT_RANK`. | Value from 0 to 1 per employee. |
| 166 — First and latest order per customer (Expert) | E-Commerce: identify each customer's earliest and latest order using window numbering. Concepts: ascending/descending `ROW_NUMBER`. | First/latest order dates, one row per customer with orders. |
| 167 — Days until customer's next order (Expert) | E-Commerce: for each order show the next order date and days between. Concepts: `LEAD`, `DATEDIFF`. | Next order and gap; NULL for final order. |
| 168 — Cumulative library loans (Expert) | Library: count loans cumulatively by borrowed date and loan ID. Concepts: windowed `COUNT`. | Running loan count. |
| 169 — Three-month moving revenue average (Expert) | E-Commerce: aggregate delivered revenue by month, then average the current and prior two available months. Concepts: CTE, window frame. | Monthly revenue and moving average. |
| 170 — Department share of total payroll (Expert) | Employee: show each department payroll and its percentage of company payroll. Concepts: window aggregate. | Department payroll and percentage. |
