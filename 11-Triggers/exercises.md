# Triggers — Exercises 141–150

The solutions create reusable audit objects in `employee_management` and one trigger per exercise. Trigger DDL is repeatable; before/after DML examples roll back their test changes.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 141 — Audit salary changes (Advanced) | Employee: after an employee update, record old/new salary and timestamp. Concepts: `AFTER UPDATE`, `OLD`, `NEW`. | Audit row records a changed salary. |
| 142 — Reject a salary reduction (Advanced) | Employee: block updates that reduce salary using `SIGNAL`. Concepts: `BEFORE UPDATE`, condition, error signaling. | Invalid reduction fails with SQLSTATE 45000. |
| 143 — Audit newly assigned project work (Advanced) | Employee: after inserting an assignment, write employee and project IDs to audit. Concepts: `AFTER INSERT`. | Assignment audit event. |
| 144 — Validate assignment hours (Advanced) | Employee: reject an assignment over 40 hours per week. Concepts: `BEFORE INSERT`, `SIGNAL`. | Oversized assignment is rejected. |
| 145 — Audit employee deletion (Advanced) | Employee: record deleted employee ID and name before the row is removed. Concepts: `BEFORE DELETE`, `OLD`. | Delete audit captures old row values. |
| 146 — Audit new hospital appointments (Advanced) | Hospital: log appointment ID and patient ID after insert. Concepts: trigger, cross-schema audit table. | Audit entry created for each appointment. |
| 147 — Audit inserted banking transactions (Advanced) | Banking: capture transaction ID, account, and amount after insert. Concepts: trigger on ledger. | Transaction audit entry. |
| 148 — Reject non-positive order quantities (Advanced) | E-Commerce: use a trigger to reject order-item quantities below one. Concepts: validation trigger. | Invalid quantity insert fails. |
| 149 — Record product price changes (Advanced) | E-Commerce: after a price update, log old and new prices. Concepts: `AFTER UPDATE`, `OLD`, `NEW`. | Price audit row. |
| 150 — Verify trigger metadata (Advanced) | Employee: list triggers in employee-management. Concepts: `INFORMATION_SCHEMA.TRIGGERS`. | Trigger names, timing, event, and table. |
