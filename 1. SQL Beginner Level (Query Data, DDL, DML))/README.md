# SQL Beginner Level: Query Data, DDL and DML

This folder contains beginner-level SQL revision notes prepared while following the **SQL Server / T-SQL** lessons in [Data with Baraa's SQL course](https://www.youtube.com/playlist?list=PLNcg_FV9n7qZY_2eAtUzEUulNjTJREhQe).

The material is organised around four foundational areas: querying data with `SELECT`, defining database objects with DDL, manipulating rows with DML, and filtering records with `WHERE`.

## Learning material

| Resource | Description |
|---|---|
| [SQL Revision Notes (PDF)](./SQL_Revision_Notes_TSQL.pdf) | A 12-page revision guide with syntax, worked examples, expected results, visual explanations, common pitfalls and a diagram-capture checklist. |

## Topics covered

### 1. Querying data with `SELECT`

The notes introduce the main clauses used to retrieve and shape query results:

- `SELECT` and `FROM`
- `WHERE`
- `ORDER BY`, including multi-column sorting
- `GROUP BY` and aggregate expressions
- `HAVING` and how it differs from `WHERE`
- `DISTINCT`
- `TOP` and `TOP ... WITH TIES`
- SQL's logical query-processing order compared with the order in which a query is written

The examples use a `customers` table and demonstrate how filtering, grouping, sorting and limiting affect the result.

### 2. Data Definition Language (DDL)

DDL changes database structures. The notes cover:

- `CREATE TABLE`
- Column data types and `NOT NULL`
- Primary keys and an overview of `UNIQUE`, `DEFAULT`, `CHECK` and `FOREIGN KEY` constraints
- `ALTER TABLE ... ADD`
- `ALTER TABLE ... DROP COLUMN`
- `DROP TABLE` and `DROP TABLE IF EXISTS`

The guide also highlights structural changes that can fail because of existing data or dependencies, and destructive operations that require care.

### 3. Data Manipulation Language (DML)

DML changes the rows stored in tables. The notes cover:

- `INSERT ... VALUES`
- `INSERT ... SELECT`
- `UPDATE` with a `WHERE` condition
- `DELETE` with a `WHERE` condition
- `TRUNCATE TABLE`
- The differences between `DELETE`, `TRUNCATE` and `DROP`

Safety reminders include checking the target rows before an `UPDATE` or `DELETE`, understanding column-to-value position mapping in inserts, and using transactions when appropriate.

### 4. Filtering with `WHERE`

The guide covers common filtering operators and patterns:

- Comparison operators: `=`, `<>`, `>`, `<`, `>=` and `<=`
- Logical operators: `AND`, `OR` and `NOT`
- Range filtering with `BETWEEN`
- List matching with `IN` and `NOT IN`
- Pattern matching with `LIKE`, `%` and `_`
- Important behaviour when comparisons involve `NULL`

## SQL environment and examples

These notes are written for **Microsoft SQL Server using T-SQL**. Examples refer to the course's `MyDatabase` sample data, including a `customers` table.

The PDF explains assumptions and data quirks relevant to its examples. To reproduce the queries, use a compatible SQL Server environment and the corresponding sample database and table structure. The PDF is a revision resource; it is not a database setup script.

## How to use this folder

1. Start with the PDF's quick-reference section to review the difference between DQL, DDL and DML and the logical query-processing order.
2. Read the relevant topic before practising the syntax in SQL Server Management Studio (SSMS).
3. Run examples against the appropriate sample tables and inspect the returned results.
4. Pay attention to the **Trap** and safety callouts; they highlight common mistakes and behaviours worth remembering.
5. Use the diagram-capture checklist at the end of the PDF as a visual revision guide.

## Notes on authorship and learning resources

This is a personal learning and revision resource created while studying Data with Baraa's SQL course. The notes draw on the course's public scripts and slides, with diagrams redrawn for revision. The PDF also identifies some additional T-SQL explanations as standard reference material rather than claiming that every point was covered verbatim in the videos.

- **Course:** [Data with Baraa – SQL course playlist](https://www.youtube.com/playlist?list=PLNcg_FV9n7qZY_2eAtUzEUulNjTJREhQe)
- **Course materials:** [DataWithBaraa/sql-ultimate-course](https://github.com/DataWithBaraa/sql-ultimate-course)

Please refer to the original course and its materials for the instructor's full explanations. This repository is an independent set of personal learning notes and practice references; it is not an official Data with Baraa resource.

---

[Back to the main repository](../README.md)
