# SQL Data Analytics Learning

A personal collection of SQL Server practice queries, revision notes, and visual reference materials developed while learning SQL with **Data with Baraa**. The repository follows a progression from beginner SQL fundamentals to intermediate querying techniques and advanced database concepts.

The purpose of this repository is to keep my learning organised, document the concepts I have practised, and provide a reference I can return to when working on SQL projects or preparing for technical interviews.

> **Learning repository, not a collection of independent portfolio projects.** The SQL scripts are practice and learning exercises based on course instruction and examples. They demonstrate my learning progression and provide a record of the concepts I have worked through.

## Learning roadmap

| Level | Focus | Materials |
|---|---|---|
| [1. Beginner SQL](<1. SQL Beginner Level (Query Data, DDL, DML)>/) | Querying data, filtering, sorting, grouping, and basic database definition and manipulation | Revision PDF |
| [2. Intermediate SQL](<2. SQL Intermediate Level>/) | Joins, aggregation, functions, set operators, conditional logic, and window functions | SQL scripts and reference images |
| [3. Advanced SQL](<3. SQL Advanced Level>/) | Subqueries, CTEs, views, temporary tables, stored procedures, triggers, indexing, execution plans, and partitioning | SQL scripts, reference images, and AI-prompt examples |

## Repository contents

### 1. Beginner SQL — Query Data, DDL and DML

The beginner section currently contains a PDF revision guide:

- [SQL Revision Notes — T-SQL](<1. SQL Beginner Level (Query Data, DDL, DML)>/SQL_Revision_Notes_TSQL.pdf)

The notes cover:

- `SELECT`, `DISTINCT`, `TOP`, and `ORDER BY`
- Filtering with `WHERE`, comparison operators, `AND`, `OR`, and `NOT`
- `BETWEEN`, `IN`, `NOT IN`, and `LIKE`
- Aggregation with `GROUP BY` and `HAVING`
- DQL, DDL, and DML
- Table operations including `CREATE`, `ALTER`, `DROP`, `INSERT`, `UPDATE`, `DELETE`, and `TRUNCATE`
- SQL query coding order and logical execution order

### 2. Intermediate SQL

This section contains practice scripts and screenshots used as visual reminders for key concepts.

| Topic | Practice file(s) |
|---|---|
| SQL joins | [SQL JOINS Basics](<2. SQL Intermediate Level/SQL JOINS Basics.sql>), [Advanced SQL Joins](<2. SQL Intermediate Level/Advanced SQL Joins.sql>) |
| Aggregate functions | [AggregateFunctions](<2. SQL Intermediate Level/AggregateFunctions.sql>) |
| Window functions | [Window Functions](<2. SQL Intermediate Level/Window Functions.sql>), [Aggregate Window Functions](<2. SQL Intermediate Level/Aggregate Window Fxns (COUNT, AVG, SUM, MIN, MAX).sql>) |
| Ranking window functions | [ROW_NUMBER, RANK, DENSE_RANK and NTILE](<2. SQL Intermediate Level/SQL Ranking Window Functions ROW_NUMBER, RANK, DENSE_RANK, NTILE.sql>) |
| Value window functions | [LEAD, LAG, FIRST_VALUE and LAST_VALUE](<2. SQL Intermediate Level/SQL Value Window Functions LEAD, LAG, FIRST_VALUE, LAST_VALUE.sql>) |
| NULL handling | [NULL Functions](<2. SQL Intermediate Level/NULL FUNCTIONS.sql>) |
| String functions | [String Functions](<2. SQL Intermediate Level/String Functions.sql>) |
| Date and time | [Date & Time Functions](<2. SQL Intermediate Level/Date&Time Functions.sql>) |
| Conditional logic and conversion | [CASE Statement](<2. SQL Intermediate Level/CASE STATEMENT.sql>), [FORMAT, CASE and CONVERT](<2. SQL Intermediate Level/Format, Case and Convert.sql>) |
| Set operators | [SET OPERATORS](<2. SQL Intermediate Level/SET OPERATORS.sql>) |
| Numeric functions | [Number Functions](<2. SQL Intermediate Level/Number Functions.sql>) |
| Database metadata | [Information Schema](<2. SQL Intermediate Level/Information Schema.sql>) |

Visual references are stored in [`2. SQL Intermediate Level/IMAGES`](<2. SQL Intermediate Level/IMAGES>/).

### 3. Advanced SQL

This section contains scripts and visual references for more advanced querying and database concepts.

| Topic | Practice file(s) |
|---|---|
| Subqueries | [SUBQUERIES](<3. SQL Advanced Level/SUBQUERIES.sql>) |
| Common Table Expressions (CTEs) | [CTEs](<3. SQL Advanced Level/CTEs.sql>) |
| Views | [SQL VIEWS](<3. SQL Advanced Level/SQL VIEWS.sql>) |
| Create table from query results | [SQL CTAS](<3. SQL Advanced Level/SQL CTAs.sql>) |
| Stored procedures | [Stored Procedures](<3. SQL Advanced Level/Stored Procedures.sql>) |
| Triggers | [SQL Triggers](<3. SQL Advanced Level/SQL Triggers.sql>) |
| Indexes | [SQL INDEXES](<3. SQL Advanced Level/SQL INDEXES.sql>), [Clustered and Non-Clustered Indexes](<3. SQL Advanced Level/SQL INDEXES (Clustered and Non-Clustered Indexes).sql>), [Columnstore and Rowstore Indexes](<3. SQL Advanced Level/SQL INDEXES (ColumnStore and RowStore Indexes).sql>), [Unique and Filtered Indexes](<3. SQL Advanced Level/SQL Unique & Filtered Indexes.sql>) |
| Index management | [Index Management](<3. SQL Advanced Level/Index Management.sql>), [Indexing Strategy](<3. SQL Advanced Level/Indexing Strategy.sql>) |
| Query execution and performance | [SQL Execution Plan](<3. SQL Advanced Level/SQL Execution Plan.sql>), [SQL Tips and Tricks](<3. SQL Advanced Level/SQL Tips and Tricks.sql>) |
| Table partitioning | [SQL Table Partitioning](<3. SQL Advanced Level/SQL Table Partitioning  Optimizes Big Table Performancd.sql>) |

Additional reference material:

- Visual notes and diagrams: [`3. SQL Advanced Level/IMAGES`](<3. SQL Advanced Level/IMAGES>/)
- AI-assisted SQL learning prompt examples: [`3. SQL Advanced Level/GOOD SQL AI PROMPTS`](<3. SQL Advanced Level/GOOD SQL AI PROMPTS>/)
- Concept reference scripts: `Data Warehouse.sql` and `ETL Process.sql`

The AI-prompt images are retained as learning references for using AI to understand SQL concepts, work through tasks, improve query readability, troubleshoot, and explore performance. They are prompts and reference examples, not a substitute for testing and understanding SQL code.

## Tools and environment

- **Database language:** Transact-SQL (T-SQL)
- **Database platform:** Microsoft SQL Server
- **SQL development environment:** SQL Server Management Studio (SSMS)

The scripts use SQL Server-specific syntax and functions. They are not intended to be fully portable to other database systems such as MySQL, PostgreSQL, or SQLite without modification.

## Database and running the scripts

Many scripts refer to tables and schemas such as `Sales.Customers`, `Sales.Orders`, and `Sales.Products`. These are sample objects used in the course exercises; they are not created by every script in this repository.

To work with the queries:

1. Set up a Microsoft SQL Server instance and connect to it using SSMS.
2. Obtain and restore the relevant course sample database, with the schemas and tables required by the script you want to run.
3. Open a `.sql` file in SSMS.
4. Select the appropriate database context before executing the query.
5. Read the query and comments, execute it, and inspect the result before moving to the next exercise.

**Important:** Some advanced scripts create, alter, or delete database objects, including tables, indexes, procedures, and triggers. Review each script before execution and use a practice database rather than a production database. Where a script depends on an object created by an earlier exercise, run the required setup first.

The repository does not currently include the sample database itself. Make sure you have the appropriate database and permission to use it before running the exercises.

## How to use this repository

- Start with the beginner revision PDF if you need to review SQL fundamentals.
- Move through the intermediate scripts by topic and use the images to reinforce concepts.
- Explore the advanced scripts after becoming comfortable with the earlier material.
- Treat the scripts as practice material: read, run, modify, and test queries rather than copying them without understanding them.
- Return to the repository as a reference when building independent SQL projects or revising for technical interviews.

## Learning resource and acknowledgement

The learning materials in this repository were developed while following **Data with Baraa's SQL course**. The course instruction and examples informed the topics and practice exercises collected here.

- [Data with Baraa — SQL course playlist on YouTube](https://youtube.com/playlist?list=PLNcg_FV9n7qZY_2eAtUzEUulNjTJREhQe)

All course instruction, original teaching materials, and associated content remain the property of their respective creator. This repository is my personal collection of practice queries, notes, and learning references; it is not an official course repository and is not affiliated with or endorsed by Data with Baraa. Original course materials are not intentionally redistributed here.

## Current status

I am currently working through the project phase of my SQL learning. This repository will be updated as I revisit concepts, improve my notes, and develop further SQL practice and independent projects.

---

*Maintained as a personal learning and revision resource.*
