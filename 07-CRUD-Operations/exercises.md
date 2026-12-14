# CRUD Operations — Exercises 093–106

Mutation examples use transactions and roll back their changes. Use the named database.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 093 — Preview a customer contact update (Advanced) | E-Commerce: select customer 10 before updating their city to Cambridge. Concepts: safe update workflow. | One row showing current value. |
| 094 — Update a customer's city (Advanced) | E-Commerce: set customer 10's city to Cambridge inside a rolled-back transaction. Concepts: `UPDATE`, `ROLLBACK`. | One changed row within the transaction; original data restored. |
| 095 — Insert a temporary course (Advanced) | University: add a temporary 1-credit course in department 1 and roll back. Concepts: `INSERT`, transaction. | Insert succeeds and is then undone. |
| 096 — Delete a cancelled order safely (Advanced) | E-Commerce: remove order 6 and its line items in a transaction, then roll back. Concepts: child-first delete, FK, transaction. | Both deletes succeed; seed order is restored. |
| 097 — Add a library member (Advanced) | Library: insert a fictional member with a unique email in a rolled-back transaction. Concepts: insert, unique key. | One new row during transaction only. |
| 098 — Increase department salaries (Advanced) | Employee: give Engineering employees a 2% raise, inspect, and roll back. Concepts: update join, arithmetic. | Engineering salaries temporarily increase by 2%. |
| 099 — Insert a payment with validation (Advanced) | E-Commerce: insert a valid card payment for order 9, then roll back. Concepts: insert, foreign key, check. | Valid payment appears in transaction. |
| 100 — Delete an orphan-free appointment (Advanced) | Hospital: delete appointment 5, then roll back. Concepts: keyed delete, transaction. | Exactly one appointment is temporarily deleted. |
| 101 — Upsert a product stock count (Advanced) | E-Commerce: use `INSERT ... ON DUPLICATE KEY UPDATE` to set product 2 stock to 41, then roll back. Concepts: upsert. | Existing product's stock changes temporarily. |
| 102 — Copy active products into a temporary report (Advanced) | E-Commerce: create a temporary table from active product IDs and names. Concepts: `CREATE TEMPORARY TABLE`, `INSERT ... SELECT`. | Temporary table contains active catalogue rows. |
| 103 — Remove expired library members with no loans (Advanced) | Library: delete qualifying member rows transactionally and roll back. Concepts: `DELETE`, `NOT EXISTS`. | Only expired members without loans are affected. |
| 104 — Set unassigned course instructor (Advanced) | University: assign instructor 1 to CS405 and roll back. Concepts: update by key, FK. | Course temporarily has a valid instructor. |
| 105 — Replace an email address safely (Advanced) | Banking: update customer 6 to a new unique email and roll back. Concepts: `UPDATE`, unique values. | One customer row changes, then is restored. |
| 106 — Delete a project's assignments only (Advanced) | Employee: delete project 3 assignments in a transaction and roll back. Concepts: child deletion, relational integrity. | Assignments are temporarily removed; project remains. |
