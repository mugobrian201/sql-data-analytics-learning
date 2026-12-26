# SQL Intermediate Level

This folder contains my intermediate-level SQL practice scripts and visual reference notes, developed while following **Data with Baraa's SQL course**. The examples use **Microsoft SQL Server and T-SQL**, with tables from the course's `Sales` sample schema.

The material builds on foundational querying and focuses on combining tables, summarising data, handling missing values, transforming dates and strings, and analysing detailed rows with window functions.

## Contents

### 1. Joins and set operations

| Script | What it covers |
|---|---|
| [SQL JOINS Basics.sql](./SQL%20JOINS%20Basics.sql) | `INNER JOIN`, `LEFT JOIN` and `RIGHT JOIN`; matching rows across customers and orders; table aliases and join conditions. |
| [Advanced SQL Joins.sql](./Advanced%20SQL%20Joins.sql) | Anti-join patterns using outer joins and `IS NULL` / `IS NOT NULL` to identify matched or unmatched records. |
| [SET OPERATORS.sql](./SET%20OPERATORS.sql) | Combining result sets with `UNION` and `UNION ALL`, including the difference in duplicate handling. |

### 2. Aggregation and conditional logic

| Script | What it covers |
|---|---|
| [AggregateFunctions.sql](./AggregateFunctions.sql) | Group-level summary calculations using `COUNT`, `SUM`, `AVG`, `MAX` and `MIN`. |
| [CASE STATEMENT.sql](./CASE%20STATEMENT.sql) | Conditional categorisation with `CASE`; examples classify sales and use the result in further summaries. |

### 3. Window functions

Window functions calculate across a defined set of related rows while retaining row-level detail in the result.

| Script | What it covers |
|---|---|
| [Window Functions.sql](./Window%20Functions.sql) | Window-function fundamentals, `OVER`, `PARTITION BY`, and comparisons with `GROUP BY`. |
| [Aggregate Window Fxns (COUNT, AVG, SUM, MIN, MAX).sql](./Aggregate%20Window%20Fxns%20%28COUNT%2C%20AVG%2C%20SUM%2C%20MIN%2C%20MAX%29.sql) | Aggregate window calculations using `COUNT`, `AVG`, `SUM`, `MIN` and `MAX`, including partitions. |
| [SQL Ranking Window Functions ROW_NUMBER, RANK, DENSE_RANK, NTILE.sql](./SQL%20Ranking%20Window%20Functions%20ROW_NUMBER%2C%20RANK%2C%20DENSE_RANK%2C%20NTILE.sql) | Integer-based ranking with `ROW_NUMBER`, `RANK`, `DENSE_RANK` and `NTILE`, plus percentage-based ranking concepts such as `CUME_DIST` and `PERCENT_RANK`. |
| [SQL Value Window Functions LEAD, LAG, FIRST_VALUE, LAST_VALUE.sql](./SQL%20Value%20Window%20Functions%20LEAD%2C%20LAG%2C%20FIRST_VALUE%2C%20LAST_VALUE.sql) | Accessing values from other rows with `LEAD`, `LAG`, `FIRST_VALUE` and `LAST_VALUE`; includes a month-over-month sales comparison example. |

The accompanying images illustrate window syntax, partitions, frames, ranking, value functions, and how window calculations differ from grouped aggregations. See the [`IMAGES`](./IMAGES/) folder.

### 4. NULL handling and data transformation

| Script | What it covers |
|---|---|
| [NULL FUNCTIONS.sql](./NULL%20FUNCTIONS.sql) | `ISNULL`, `COALESCE`, `NULLIF`, `IS NULL` and `IS NOT NULL`; examples of handling missing values in calculations and text. |
| [String Functions.sql](./String%20Functions.sql) | Text concatenation and transformations, including `CONCAT`, `LOWER`, `UPPER` and `TRIM`. |
| [Number Functions.sql](./Number%20Functions.sql) | Numeric operations with `ROUND` and `ABS`. |
| [Date&Time Functions.sql](./Date%26Time%20Functions.sql) | Retrieving the current date/time, hard-coded date values, and extracting date parts such as year, month and day. |
| [Format, Case and Convert.sql](./Format%2C%20Case%20and%20Convert.sql) | Formatting date/time values and converting data types with `FORMAT`, `CAST` and `CONVERT`; includes custom date formatting. |

### 5. Database metadata

| Script | What it covers |
|---|---|
| [Information Schema.sql](./Information%20Schema.sql) | Querying `INFORMATION_SCHEMA.COLUMNS` to inspect table and column metadata. |

## Visual reference notes

The [`IMAGES`](./IMAGES/) folder contains screenshots saved during the lessons for quick revision. Topics represented include:

- Window-function fundamentals, syntax, partitions and frames.
- Window functions compared with `GROUP BY`.
- Aggregate, ranking and value window functions.
- `LEAD` and `LAG` syntax.
- `CASE` expressions.
- `CAST`, `CONVERT` and `FORMAT`.
- Date/time formatting styles and specifiers.
- `NULL`, empty strings and blank spaces.

These images are supplementary revision aids. The SQL scripts remain the main practice material.

## How to use the scripts

1. Set up Microsoft SQL Server and open the scripts in SQL Server Management Studio (SSMS) or another compatible SQL Server client.
2. Make sure the course sample database and required `Sales` schema tables are available before running examples. The scripts refer to objects such as `Sales.Customers`, `Sales.Orders` and `Sales.Employees`.
3. Open one script at a time and read the comments describing the question or task.
4. Execute the query and inspect the result set. Where useful, modify the selected columns, filter conditions, sort order or window partition to test your understanding.
5. Use the corresponding images for visual revision, especially for window-function syntax and frames.

**Compatibility:** These scripts are written for SQL Server / T-SQL. Some syntax and functions may differ in MySQL, PostgreSQL, SQLite or other database systems.

## Learning resource and attribution

These are personal practice scripts and learning notes created while studying [Data with Baraa's SQL course playlist](https://www.youtube.com/playlist?list=PLNcg_FV9n7qZY_2eAtUzEUulNjTJREhQe). The course's original materials are available in the [DataWithBaraa SQL Ultimate Course repository](https://github.com/DataWithBaraa/sql-ultimate-course).

This folder is an independent learning reference, not an official course resource. The examples are based on the course's teaching datasets and exercises; they should not be presented as independent client or production projects.

---

[Back to the main repository](../README.md) · [Beginner SQL](../1.%20SQL%20Beginner%20Level%20%28Query%20Data%2C%20DDL%2C%20DML%29/README.md) · [Advanced SQL](../3.%20SQL%20Advanced%20Level/README.md)
