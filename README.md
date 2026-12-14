# SQL Exercises & Practice

[![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?logo=mysql&logoColor=white)](https://dev.mysql.com/doc/)
[![Exercises](https://img.shields.io/badge/exercises-200-2ea44f)](#exercise-statistics)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

A structured, hands-on SQL curriculum for learners preparing for technical interviews, coursework, and practical database work. The primary dialect is **MySQL 8.0+**. Exercises progress from introductory queries to analytical SQL, schema design, and database programming.

## Contents

- [Learning objectives](#learning-objectives)
- [Technologies](#technologies)
- [Repository structure](#repository-structure)
- [Exercise statistics](#exercise-statistics)
- [Getting started](#getting-started)
- [Running an exercise](#running-an-exercise)
- [Learning roadmap](#learning-roadmap)
- [Contributing](#contributing)

## Learning objectives

- Retrieve, filter, sort, and transform relational data.
- Summarize data with aggregate functions and grouped queries.
- Combine related tables and reason about missing matches.
- Write nested, correlated, and common table expression queries.
- Safely modify data and design normalized relational schemas.
- Use constraints, indexes, views, procedures, and triggers appropriately.
- Analyze ordered data with MySQL 8 window functions and recursive CTEs.
- Translate realistic business questions into verifiable SQL.

## Technologies

- MySQL Community Server 8.0 or later
- MySQL command-line client (or a compatible SQL IDE)
- UTF-8 (`utf8mb4`) sample schemas with InnoDB foreign keys

## Repository structure

```text
00-Database-Setup/              Six independent schemas and sample datasets
01-SQL-Basics/                  Exercises and solutions
02-Filtering-and-Sorting/
03-Aggregate-Functions/
04-Grouping-and-Having/
05-Joins/
06-Subqueries/
07-CRUD-Operations/
08-Database-Design/
09-Constraints-and-Indexes/
10-Views-and-Procedures/
11-Triggers/
12-CTE-and-Window-Functions/
13-Advanced-SQL/
14-Real-World-Projects/
15-SQL-Interview-Challenges/
```

Each topic contains `exercises.md` (prompts, concepts, and expected results) and `solutions.sql` (numbered answers with brief explanations). Solutions identify the database they use; mutation exercises use transactions and roll back their sample changes.

The six practice databases are University Management, E-Commerce, Banking, Library, Hospital, and Employee Management. Each folder in `00-Database-Setup` includes `create_database.sql`, `create_tables.sql`, `insert_data.sql`, and `sample_queries.sql`. Sample data is fictional.

## Exercise statistics

| Topic | Exercises | IDs |
|---|---:|---:|
| SQL basics | 14 | 001–014 |
| Filtering and sorting | 16 | 015–030 |
| Aggregate functions | 14 | 031–044 |
| Grouping and HAVING | 14 | 045–058 |
| Joins | 18 | 059–076 |
| Subqueries | 16 | 077–092 |
| CRUD operations | 14 | 093–106 |
| Database design | 10 | 107–116 |
| Constraints and indexes | 12 | 117–128 |
| Views and procedures | 12 | 129–140 |
| Triggers | 10 | 141–150 |
| CTE and window functions | 20 | 151–170 |
| Advanced SQL | 12 | 171–182 |
| Real-world projects | 10 | 183–192 |
| Interview challenges | 8 | 193–200 |
| **Total** | **200** | **001–200** |

Difficulty rises progressively: **Beginner** (001–030), **Intermediate** (031–076), **Advanced** (077–150), and **Expert** (151–200). A few later-topic exercises introduce an easier concept as context for a more advanced technique.

## Getting started

1. Install MySQL 8.0+ and make sure the server is running.
2. Clone or download this repository.
3. From the repository root, initialize the databases you want. For example:

   ```sh
   mysql -u root -p < 00-Database-Setup/E-Commerce/create_database.sql
   mysql -u root -p < 00-Database-Setup/E-Commerce/create_tables.sql
   mysql -u root -p < 00-Database-Setup/E-Commerce/insert_data.sql
   ```

4. Repeat for each database used by your selected exercise. Setup is intentionally split into create database, create tables, and seed data steps. Do not rerun `insert_data.sql` against already-seeded tables; unique keys will correctly reject duplicates.

On Windows PowerShell, use the same commands with backslash paths, for example:

```powershell
Get-Content .\00-Database-Setup\E-Commerce\create_database.sql | mysql -u root -p
```

## Running an exercise

1. Read the prompt and expected result in the topic's `exercises.md`.
2. Set up every sample database referenced by the topic's solution file, if you have not already. A few solution files intentionally switch between schemas.
3. Try the query before opening `solutions.sql`.
4. Run a solution from the repository root:

   ```sh
   mysql -u root -p < 05-Joins/solutions.sql
   ```

   Solution files set their own database with `USE`. Some advanced answers use `DELIMITER` for stored-program definitions, so execute those files with the MySQL client rather than pasting individual statements into a generic query runner.
5. Compare the output shape and row meaning with the prompt's expected result. The seed data is deliberately small enough to inspect while still supporting multi-table and analytical questions.

Exercises that create schema objects may be rerun only after dropping the named practice object. CRUD examples use `START TRANSACTION` and `ROLLBACK`, so their sample changes do not persist.

## Learning roadmap

1. Complete basics and filtering; practice predicting row counts.
2. Learn aggregates, grouping, and joins; validate totals at each join step.
3. Use subqueries and CRUD safely; understand keys and normalization.
4. Explore indexes, views, stored programs, and triggers.
5. Practice CTEs, window functions, optimization, and full business scenarios.
6. Revisit the interview set under a time limit and explain trade-offs aloud.

## Contributing

Contributions should use MySQL 8.0-compatible syntax, preserve existing exercise IDs, and include a distinct prompt, tested solution, concise explanation, and expected result. Keep sample data fictional and minimal, prefer deterministic results with explicit ordering when order matters, and avoid changing the setup schemas without updating dependent prompts and solutions. Open an issue for substantial curriculum changes before submitting a pull request.

## License

This project is released under the MIT License; see [LICENSE](LICENSE).
