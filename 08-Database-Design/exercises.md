# Database Design — Exercises 107–116

These exercises use executable DDL in a scratch schema named `sql_design_lab`; the objects are independent of the six teaching databases.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 107 — Separate customer and order facts (Advanced) | Design customer and order tables with a one-to-many relationship. Concepts: entity boundaries, PK, FK. | Two tables with an order FK to customer. |
| 108 — Model product categories (Advanced) | Create category and product tables so category names are stored once. Concepts: normalization, one-to-many. | Category lookup and product FK. |
| 109 — Resolve book-author many-to-many (Advanced) | Create author and book entities plus a bridge table. Concepts: M:N relationship, composite PK. | Three tables and unique bridge pairs. |
| 110 — Normalize a repeated enrollment sheet (Advanced) | Store students and courses separately and model semester-specific grades. Concepts: normalization, composite uniqueness. | Enrollment links both parents and prevents duplicate term registration. |
| 111 — Model employee reporting lines (Advanced) | Create employees with an optional manager who is another employee. Concepts: self-referencing FK. | Nullable manager key references employee key. |
| 112 — Choose precise money and date types (Advanced) | Define an invoice table with amount, issue date, and optional payment date. Concepts: type selection, NULL semantics. | Fixed-point amount and DATE columns. |
| 113 — Enforce a valid appointment status (Advanced) | Create appointment table with allowed statuses and non-negative fee. Concepts: `CHECK`, `ENUM`. | Status domain and fee constraint. |
| 114 — Represent multiple project assignments (Advanced) | Create assignment relation keyed by employee and project. Concepts: composite key, relationship attributes. | Pair uniqueness and hours-per-week attribute. |
| 115 — Store a product's categories without CSV values (Advanced) | Model products that can belong to multiple categories. Concepts: normalization, bridge relation. | Product/category/bridge tables; no comma-separated IDs. |
| 116 — Inspect sample schema foreign keys (Advanced) | Query metadata for employee-management foreign-key relationships. Concepts: `INFORMATION_SCHEMA`. | Constraint, table, and referenced-table rows. |
