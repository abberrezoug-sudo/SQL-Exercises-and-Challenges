# Filtering and Sorting — Exercises 015–030

Use `university_management` unless stated otherwise.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 015 — Computer science students (Beginner) | Find students in department 1. Concepts: `WHERE`, equality. | Students assigned to Computer Science. |
| 016 — Recent students (Beginner) | Find students enrolled on or after 2023-01-01. Concepts: date comparison. | Newer enrollment dates first. |
| 017 — Mid-range grades (Beginner) | Find enrollments graded from 80 through 90 inclusive. Concepts: `BETWEEN`. | Matching grade records. |
| 018 — High-credit courses (Beginner) | Find courses with 4 or more credits. Concepts: comparison operators. | Courses meeting the threshold. |
| 019 — Selected departments (Beginner) | Find students in departments 1, 2, or 4. Concepts: `IN`. | Students in any listed department. |
| 020 — Names beginning with A (Beginner) | Find students whose first name begins with A. Concepts: `LIKE`. | Matching first names. |
| 021 — Email domain match (Beginner) | Find students with an `.edu` email. Concepts: wildcard matching. | Student rows ending in `.edu`. |
| 022 — Students without a department (Beginner) | Find students whose department is unknown. Concepts: `IS NULL`. | Unassigned students only. |
| 023 — Courses with an instructor (Beginner) | Find courses with a non-null instructor ID. Concepts: `IS NOT NULL`. | Assigned courses only. |
| 024 — Order the gradebook (Beginner) | List grade, student ID, and course ID from highest grade to lowest. Concepts: `ORDER BY DESC`. | Highest grade first. |
| 025 — First four students (Beginner) | List students by ID and return the first four. Concepts: `LIMIT`. | Four deterministic rows. |
| 026 — Second page of courses (Beginner) | List courses by ID, skipping three and returning three. Concepts: `LIMIT`, `OFFSET`. | Rows 4–6 in ID order. |
| 027 — Two-condition grade search (Beginner) | Find grade records at least 90 in Spring 2025. Concepts: `AND`. | High-scoring spring enrollments. |
| 028 — Outside departments (Beginner) | Find students not in departments 1 or 2. Concepts: `NOT IN`, null behavior. | Students with another department; unassigned rows are excluded. |
| 029 — Grade or missing grade (Beginner) | Find enrollments that are ungraded or scored below 70. Concepts: `OR`, `IS NULL`. | Incomplete or low-grade records. |
| 030 — Case-insensitive name search (Beginner) | Find students whose last name contains `son`. Concepts: `LIKE`, collation. | Matching surnames regardless of letter case. |
