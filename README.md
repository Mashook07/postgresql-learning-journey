# PostgreSQL Learning Journey 🚀

Welcome to the **PostgreSQL Learning Hub**! This repository serves as a step-by-step practical guide to mastering the fundamentals of **PostgreSQL**. It is structured as a 5-stage progressive learning experience, moving from basic table creation to advanced data aggregation and integrity constraints.

Each stage is accompanied by a dedicated SQL script containing clean, well-commented code designed to run in any PostgreSQL environment.

---

## 📚 Course Curriculum (6 Learning Phases)

### 📁 [Stage 1: Basic Table Creation (DDL)](./01_table_creation.sql)
- **Concepts**: Creating tables, defining column names, and assigning basic data types.
- **Learn about**: `INT` (numeric integers) and `VARCHAR(N)` (variable-length string characters).

### 📁 [Stage 2: Inserting and Querying Data (DML)](./02_data_insertion.sql)
- **Concepts**: Inserting complete rows, inserting into specific columns, and fetching records.
- **Learn about**: The `INSERT INTO` command, how values map to columns, handling omissions (`NULL`), and standard data retrieval using `SELECT *`.

### 📁 [Stage 3: Updating and Deleting Records (DML)](./03_data_modification.sql)
- **Concepts**: Modifying records, deleting records, and targeting specific rows using conditions.
- **Learn about**: The `UPDATE ... SET` statement, the `DELETE FROM` statement, and conditional logic filtering using the `WHERE` clause.

### 📁 [Stage 4: Database Constraints & Data Integrity](./04_constraints_and_validation.sql)
- **Concepts**: Preventing invalid data entries by applying system rules to columns.
- **Learn about**: 
  - `SERIAL PRIMARY KEY` (auto-incrementing unique identifiers)
  - `NOT NULL` (requiring fields to be filled)
  - `UNIQUE` (preventing duplicates, e.g., SKU codes)
  - `CHECK` (evaluating conditional ranges, e.g., `price > 0`)
  - `DEFAULT` (defining fallback values, e.g., current date, true/false state)

### 📁 [Stage 5: Data Aggregation & Grouping (DQL)](./05_aggregation_and_grouping.sql)
- **Concepts**: Collapsing datasets and extracting summary insights.
- **Learn about**: Using the `GROUP BY` statement alongside SQL aggregate functions like `COUNT()`, `AVG()`, `SUM()`, `ROUND()`, and sorting with `ORDER BY`.

### 📁 [Stage 6: Practice Exercises & Solved Queries](./06_practice_queries.sql)
- **Concepts**: Synthesizing database constraints, data retrieval clauses, ordering, grouping, and subqueries.
- **Learn about**: Applying SQL statements in practical tests (Basic clauses and advanced aggregate/conditional questions).

---

## 🛠️ Local Setup & How to Run

Follow these instructions to run the SQL scripts on your local PostgreSQL database:

### 1. Prerequisite: Install PostgreSQL
- Download and install PostgreSQL from the official website: [postgresql.org/download](https://www.postgresql.org/download/)
- During installation, you will configure a password for the default `postgres` user and install **pgAdmin** (a GUI administration tool).

### 2. Connect via `psql` (Command Line)
Open your terminal/command prompt and connect to your local PostgreSQL instance:
```bash
psql -U postgres
```
*(Enter the password you created during installation when prompted.)*

### 3. Create and Connect to a Practice Database
Run the following SQL commands to create a fresh learning sandbox:
```sql
CREATE DATABASE learning_db;
\c learning_db;
```

### 4. Running the Scripts
You can copy and paste the contents of each file into your database query terminal in order, or use the `\i` command in `psql` to execute the files directly:
```sql
\i 'path/to/01_table_creation.sql'
\i 'path/to/02_data_insertion.sql'
\i 'path/to/03_data_modification.sql'
\i 'path/to/04_constraints_and_validation.sql'
\i 'path/to/05_aggregation_and_grouping.sql'
\i 'path/to/06_practice_queries.sql'
```

Alternatively, you can copy the queries and run them inside the query tool of **pgAdmin**.

---

## 🧑‍💻 Author
- **GitHub**: [@Mashook07](https://github.com/Mashook07)

Happy Querying! 🐘
