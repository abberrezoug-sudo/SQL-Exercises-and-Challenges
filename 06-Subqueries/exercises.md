# Subqueries — Exercises 077–092

Use the named database for each prompt.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 077 — Above-average products (Advanced) | E-Commerce: find products priced above the overall average. Concepts: scalar subquery. | Products above mean price. |
| 078 — Employees above company average (Advanced) | Employee: list employees paid above company-wide average salary. Concepts: scalar subquery. | Above-average employees. |
| 079 — Courses with enrolled students (Advanced) | University: use `EXISTS` to find courses with at least one enrollment. Concepts: correlated existence. | Courses with a matching row. |
| 080 — Never-ordered customers (Advanced) | E-Commerce: find customers without orders. Concepts: `NOT EXISTS`. | Customers who have never ordered. |
| 081 — Employees above their department average (Advanced) | Employee: compare each salary with the mean for that employee's department. Concepts: correlated scalar subquery. | Above-local-average employees. |
| 082 — Most expensive product (Advanced) | E-Commerce: return every product tied for maximum price. Concepts: aggregate subquery. | Maximum-priced product rows. |
| 083 — Students with a top grade (Advanced) | University: find students having at least one grade >= 95. Concepts: `IN` subquery. | Students with a qualifying enrollment. |
| 084 — Product categories represented in orders (Advanced) | E-Commerce: list categories with a sold product. Concepts: nested `IN`. | Categories linked to an order item. |
| 085 — Department highest paid (Advanced) | Employee: find employee(s) earning the department's maximum salary. Concepts: correlated subquery, ties. | Top earner(s) in each represented department. |
| 086 — Above-average order value (Advanced) | E-Commerce: find orders whose item total exceeds mean order total. Concepts: derived table and scalar subquery. | Above-mean order IDs and totals. |
| 087 — Students enrolled in Statistics (Advanced) | University: return student names for course code MATH120. Concepts: nested subqueries. | Matching enrolled students. |
| 088 — Accounts with above-average balance (Advanced) | Banking: list active accounts with balances above the active-account average. Concepts: scalar subquery. | Above-mean active accounts. |
| 089 — Borrowed and never-borrowed members (Advanced) | Library: use `UNION` to combine members who have loans and members without loans, labeling each group. Concepts: `UNION`. | Every member exactly once with a status label. |
| 090 — Scheduled patients or completed patients (Advanced) | Hospital: combine patient IDs from scheduled appointments and completed appointments. Concepts: `UNION` deduplication. | Unique qualifying patient IDs. |
| 091 — Payment and unpaid order values (Advanced) | E-Commerce: return order IDs and totals for paid orders plus orders without payment, marking each case. Concepts: `UNION ALL`, anti-subquery. | Paid and unpaid order sets, no accidental deduplication. |
| 092 — Category price tier (Advanced) | E-Commerce: use `CASE` to label products below 25, 25–100, and over 100. Concepts: conditional expressions. | Each product and its tier. |
