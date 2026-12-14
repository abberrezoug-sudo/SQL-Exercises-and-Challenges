# Sample database setup

Each child folder is a separate MySQL 8.0+ database and contains four scripts:

1. `create_database.sql`
2. `create_tables.sql`
3. `insert_data.sql`
4. `sample_queries.sql`

Run the first three scripts in that order. From the repository root:

```sh
mysql -u root -p < 00-Database-Setup/University-Management/create_database.sql
mysql -u root -p < 00-Database-Setup/University-Management/create_tables.sql
mysql -u root -p < 00-Database-Setup/University-Management/insert_data.sql
mysql -u root -p < 00-Database-Setup/University-Management/sample_queries.sql
```

Repeat with any other database folder. Seed scripts are intended for a fresh schema and are not idempotent. Data is fictional and provided solely for practice.
