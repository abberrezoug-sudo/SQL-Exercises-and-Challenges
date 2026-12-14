# Constraints and Indexes — Exercises 117–128

Use the named database. DDL may be rerun after dropping the named index/object.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 117 — Inspect product unique constraints (Advanced) | E-Commerce: inspect unique indexes on products. Concepts: metadata. | Index names and uniqueness flags. |
| 118 — Find a foreign-key column (Advanced) | University: list FK columns and referenced tables. Concepts: `INFORMATION_SCHEMA`. | Course/enrollment relationship metadata. |
| 119 — Add customer city index (Advanced) | E-Commerce: create an index supporting city lookups. Concepts: secondary index. | Index created on `customers.city`. |
| 120 — Explain an indexed account lookup (Advanced) | Banking: inspect the plan for transaction history by account and date. Concepts: `EXPLAIN`, composite index. | Optimizer plan for the indexed predicate. |
| 121 — Audit a missing doctor email attribute (Advanced) | Hospital: inspect whether the doctors table has an email column before proposing a unique constraint. Concepts: metadata, schema evolution. | No email column is returned; the schema needs a deliberate migration before uniqueness can be enforced. |
| 122 — Check project budget constraints (Advanced) | Employee: inspect CHECK constraints on projects. Concepts: check metadata. | Constraint name and expression. |
| 123 — Add a constrained practice table (Advanced) | Create a scratch table requiring positive quantity and unique SKU. Concepts: `UNIQUE`, `CHECK`. | DDL succeeds with both constraints. |
| 124 — Find duplicate customer cities (Advanced) | E-Commerce: report city values shared by more than one customer. Concepts: duplicate detection, `HAVING`. | Duplicate city groups and counts. |
| 125 — Index loan due dates (Advanced) | Library: create an index that supports overdue-loan filtering. Concepts: index design. | Index on returned and due dates. |
| 126 — Inspect query plan for product category lookup (Advanced) | E-Commerce: explain a category-filtered product query. Concepts: `EXPLAIN`. | Plan shows chosen access path. |
| 127 — Composite index for appointments (Advanced) | Hospital: add an index on doctor and appointment time. Concepts: composite index and leftmost prefix. | Composite index exists in requested order. |
| 128 — Inspect all employee indexes (Advanced) | Employee: list indexes for employees. Concepts: `SHOW INDEX`. | Primary, unique, and FK supporting indexes. |
