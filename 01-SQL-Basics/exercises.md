# SQL Basics — Exercises 001–014

Use `university_management` unless stated otherwise. Each expected result describes the output shape; inspect the seed data for exact rows.

| ID / title / level | Problem and concepts | Expected result |
|---|---|---|
| 001 — List all students (Beginner) | Return every student column. Concepts: `SELECT`, `FROM`. | All 12 student records. |
| 002 — Student directory (Beginner) | Return first name, last name, and email only. Concepts: projection. | Three columns, one row per student. |
| 003 — Course catalogue (Beginner) | Show course code and course name. Concepts: column selection. | One row per course. |
| 004 — Friendly course labels (Beginner) | Show course name as `title` and credits as `credit_value`. Concepts: aliases. | Two renamed columns. |
| 005 — Distinct course credits (Beginner) | List each distinct credit value. Concepts: `DISTINCT`. | Unique credit values only. |
| 006 — Student name cards (Beginner) | Return a `full_name` built from first and last names. Concepts: `CONCAT`, aliases. | One full-name string per student. |
| 007 — Enrollment term labels (Beginner) | List distinct enrollment semester values. Concepts: `DISTINCT`. | Each semester once. |
| 008 — Course credit arithmetic (Beginner) | Return course code and credits multiplied by 3 as `contact_hours`. Concepts: expressions. | One calculated value per course. |
| 009 — Student email domains (Beginner) | Return student email and the substring after `@` as `email_domain`. Concepts: string functions. | Email and domain columns. |
| 010 — Course description (Beginner) | Build `course_code: course_name` as `course_label`. Concepts: `CONCAT`. | One formatted label per course. |
| 011 — Instructor pay in thousands (Beginner) | Show instructor name and salary / 1000 rounded to one decimal. Concepts: arithmetic, `ROUND`. | Salary in thousands. |
| 012 — Course records without instructor names (Beginner) | Return code, name, and instructor ID (including nulls). Concepts: nullable columns. | All courses, including unassigned course. |
| 013 — Literal report heading (Beginner) | Return one row with the literal `University course report` as `report_name`. Concepts: literal expressions. | A single row and one column. |
| 014 — Student roster order (Beginner) | List student IDs and last names ordered by ID. Concepts: `ORDER BY`. | Stable ascending roster. |
