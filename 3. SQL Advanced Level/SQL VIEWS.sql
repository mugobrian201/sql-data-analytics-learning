-- SQL VIEWS
-- 3-level architecture of database;
-- 1. View (External) Level -  highest level of abstraction in the db (accessed by end users; multiple users for specific tasks) eg to Business Analysts, Data Visualizations and Dashboards
-- 2. Logical (conceptual) Level - (medium level of abstraction) deal how to organize/structure your data ie creating tables,relationships, views, indexes, procedures, functions  (accessed by application developers and data engineers)
-- 3. Physical (internal) level - (lowest level of abstraction)lowest level where data is actually stored (accessed by database administrators)

-- View - a virtual table that based on the result set of a query, without storing the data in a database (they are persisted SQL queries in the db)
-- A db table is a physical table. Has the table and its structure but no query; views have the structure of the table but no data inside it. However, it has a query for the table
-- The Query in the view will result to the physical table as the output

-- Use Cases for Views
-- Central Complex Query Logic - to store central, complex query logic in the db for access by multiple queries, reducing project complexity
-- Find the running total of sales for each month
                    -- Briefly on DATETRUNC(datepart, date) 
                    -- rounds a date or timestamp down to the start of a chosen time unit (like a day, week, month, or year) 
                    -- while keeping it as a date/time value.

-- Solution with CTEs
WITH CTE_Monthly_Summary AS (
    select 
    DATETRUNC(month, OrderDate) OrderMonth,
    SUM(Sales) TotalSales,
    COUNT(OrderID) TotalOrders,
    SUM(Quantity) TotalQuantities
    from Sales.Orders
    GROUP BY DATETRUNC(month, OrderDate)
)
select
OrderMonth,
TotalSales,
SUM(TotalSales) OVER(ORDER BY OrderMonth) AS RunningTotal
FROM CTE_Monthly_Summary


-- Solution with views
-- IF A TABLE/VIEW IS CREATED WITHOUT SPECIFYING A SCHEMA, IT DEFAULTS TO THE DBO
-- Creating a view instead of a CTE 
CREATE VIEW Sales.V_Monthly_Summary AS 
(
    select 
    DATETRUNC(month, OrderDate) OrderMonth,
    SUM(Sales) TotalSales,
    COUNT(OrderID) TotalOrders,
    SUM(Quantity) TotalQuantities
    from Sales.Orders
    GROUP BY DATETRUNC(month, OrderDate)
)
-- Selecting from a view instead of CTE
select
OrderMonth,
TotalSales,
SUM(TotalSales) OVER(ORDER BY OrderMonth) AS RunningTotal
FROM Sales.V_Monthly_Summary;


-- Dropping your view
-- DROP VIEW dbo.V_Monthly_Summary

 -- Updating your view; You can first drop the view then recreate your view with the necessary changes
 -- Or T-SQL (Transact-SQL is an extension of SQL that adds programming features)
 -- Example of how T-SQL works (not a deep dive)
 /*
 IF OBJECT_ID ('Sales.V_Monthly_Summary', 'V') IS NOT NULL
     DROP VIEW Sales.V_Monthly_Summary;
GO
CREATE VIEW Sales.V_Monthly_Summary AS 
(
    select 
    DATETRUNC(month, OrderDate) OrderMonth,
    SUM(Sales) TotalSales,
    COUNT(OrderID) TotalOrders,
    SUM(Quantity) TotalQuantities
    from Sales.Orders
    GROUP BY DATETRUNC(month, OrderDate)
)
*/


-- Hide Complexity - offers users more friendly and easy-to-consume objects
-- Provide a view that combines details from orders, products, customers and employees
CREATE VIEW Sales.V_Order_Details AS (
    select 
    o.OrderID,
    o.OrderDate,
    p.Product,
    p.Category,
    COALESCE(c.FirstName, '') + ' ' + COALESCE(c.LastName, '') AS CustomerName,
    c.Country AS CustomerCountry,
    COALESCE(e.FirstName, '') + ' ' + COALESCE(e.LastName, '') AS SalesName,
    e.Department,
    --CustomerID,
    --SalesPersonID
    o.Sales,
    o.Quantity
    from Sales.Orders o
    LEFT JOIN Sales.Products p
    ON p.ProductID = o.ProductID
    LEFT JOIN Sales.Customers c
    ON c.CustomerID = o.CustomerID
    LEFT JOIN Sales.Employees e
    ON e.EmployeeID = o.SalesPersonID
)

select *
from Sales.V_Order_Details;

-- Data Security - Implement security and protect sensitive data, by hiding columns and/or rows from tables
-- Provide a view for EU Sales Team that combines details from all tables and excludes data related to USA
CREATE VIEW Sales.V_EU_Sales_Team AS (
    select *
    from Sales.V_Order_Details
    WHERE CustomerCountry != 'USA'
)

select *
from Sales.V_EU_Sales_Team;


-- Flexible and Dynamic
-- Multiple Languages
-- Virtual Data Marts in a DWH (because they provide a flexible and efficient way to present data) - BARAA HIGHLY RECOMMENDS THIS IN PROJECTS
,



