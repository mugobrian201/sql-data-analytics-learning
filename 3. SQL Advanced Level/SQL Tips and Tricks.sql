 -- IMPORTANT NOTE; For small-medium tables, the query optimizer may react similarly to different query styles
 -- GOLDEN RULE ; ALWAYS CHECK THE EXECUTION PLAN TO CONFIRM PERFORMANCE IMPROVEMENTS WHEN OPTIMIZING YOUR QUERY.
 -- IF THERE IS NO IMPROVEMENT, THEN JUST FOCUS ON READABILITY.

 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- TIP 1 : SELECT ONLY WHAT YOU NEED
 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
-- Bad Practice is selecting everything ie SELECT * FROM ------------

 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- TIP 2 : AVOID UNNECESSARY DISTINCT & ORDER BY
 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- Bad Practice
 SELECT DISTINCT
 FirstName
 FROM Sales.Customers
 ORDER BY FirstName;

 -- Good Practice
 SELECT FirstName
 FROM Sales.Customers;

  -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- TIP 3 : FOR EXPLORATION PURPOSES, LIMIT ROWS!
 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- Bad Practice
 SELECT OrderID, Sales from Sales.Orders;
 -- Good Practice
 SELECT TOP 10 OrderID, Sales FROM Sales.Orders;

  --------------------------------------------------------------------------------
 --------------------------------------------------------------------------------
 -- TIP 4 : CREATE NONCLUSTERED INDEX ON FREQUENTLY USED COLUMNS IN WHERE CLAUSE
 --------------------------------------------------------------------------------
 --------------------------------------------------------------------------------
 
 SELECT * FROM Sales.Orders WHERE OrderStatus = 'Delivered'

 CREATE NONCLUSTERED INDEX Idx_Orders_OrderStatus ON Sales.Orders (OrderStatus)

  -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- TIP 5 : AVOID APPLYING FUNCTIONS TO COLUMNS IN WHERE CLAUSE
 -- Functions on columns can block usage
 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------

  -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- TIP 6 : SELECT ONLY WHAT YOU NEED
 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- Bad Practice
 SELECT * FROM Sales.Orders WHERE YEAR(OrderDate) = 2025

 -- Good Practice
 SELECT * FROM Sales.Orders WHERE OrderDate BETWEEN '2025-01-01' AND '2025-12-31'

  -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- TIP 7 : AVOID LEADING WILDCARDS, AS THEY PREVENT INDEX USAGE 
 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- Bad Practice
 SELECT * FROM Sales.Customers WHERE LastName LIKE '%Gold%'
 -- Good Practice
 SELECT * FROM Sales.Customers WHERE LastName LIKE 'Gold%'

  -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- TIP 8 : USE IN INSTEAD OF MULTIPLE OR CONDITIONS
 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- Showing in orders where CustomerID = 1,2,3
 --Bad Practice
 SELECT * FROM Sales.Orders WHERE CustomerID = 1 OR CustomerID = 2 OR CustomerID = 3
 -- Good Practice - Better Performance
 SELECT * FROM Sales.Orders WHERE CustomerID IN (1, 2, 3)

 -- TIPS WHEN JOINING TABLES
  -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- TIP 9 : UNDERSTANT THE SPEED OF JOINS AND USE INNER JOIN WHEN POSSIBLE
 -- LEFT & RIGHT JOIN - Slightly slower performance
 -- OUTER JOIN - Worst Performance
 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------

  ------------------------------------------------------------------------------------
 -------------------------------------------------------------------------------------
 -- TIP 10 : USE EXPLICIT JOINS (ANSI JOINS) INSTEAD OF IMPLICIT JOINS (NON-ANSI JOINS)
 -------------------------------------------------------------------------------------
 -------------------------------------------------------------------------------------
 -- Bad Practice
 SELECT o.OrderID, c.FirstName
 FROM Sales.Customers c, Sales.Orders o
 WHERE c.CustomerID = o.CustomerID;

 -- Good Practice 
 SELECT o.OrderID, c.FirstName
 FROM Sales.Customers c
 INNER JOIN Sales.Orders o
 ON c.CustomerID = o.CustomerID;

  -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- TIP 11 : MAKE SURE TO INDEX THE COLUMNS USED IN THE ON CLAUSE
 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 
 SELECT o.OrderID, c.FirstName
 FROM Sales.Customers c
 INNER JOIN Sales.Orders o
 ON c.CustomerID = o.CustomerID;

 CREATE NONCLUSTERED INDEX IX_Orders_CustomerID ON Sales.Orders (CustomerID) -- c.CustomerID was already indexed

   -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- TIP 12 : FILTER BEFORE JOINING (Big Tables)
 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- Filter After Join (WHERE) - RECOMMENDED FOR SMALL/MEDIUM SIZED TABLES
SELECT c.FirstName, o.OrderID
FROM Sales.Customers c
INNER JOIN Sales.Orders o
ON c.CustomerID = o.CustomerID
WHERE o.OrderStatus = 'Delivered'

-- Filter During Join (ON)
SELECT c.FirstName, o.OrderID
FROM Sales.Customers c
INNER JOIN Sales.Orders o
  ON c.CustomerID = o.CustomerID
AND o.OrderStatus = 'Delivered'

-- Filter Before Join (SUBQUERY) - can also use CTEs - FOR BIG TABLES
SELECT c.FirstName, o.OrderID
FROM Sales.Customers c
INNER JOIN (SELECT OrderID, CustomerID FROM Sales.Orders WHERE OrderStatus = 'Delivered') o
ON c.CustomerID = o.CustomerID

 --------------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- TIP 13 : AGGREGATE BEFORE JOINING (BIG TABLES)
 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- Best for Small-Medium Tables
 -- Grouping and Joining
SELECT c.CustomerID, c.FirstName, COUNT(o.OrderID) AS OrderCount
FROM Sales.Customers c
INNER JOIN Sales.Orders o
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FirstName

-- Best for Big Tables
-- Pre-aggregated Subquery
SELECT c.CustomerID, c.FirstName, o.OrderCount
FROM Sales.Customers c
INNER JOIN (
    SELECT CustomerID, COUNT(OrderID) AS OrderCount
    FROM Sales.Orders
    GROUP BY CustomerID
) o
ON c.CustomerID = o.CustomerID

-- Bad Practice
-- Correlated Subquery (avoid them, inefficient because SQL executes aggregations for every row) 
SELECT
    c.CustomerID,
    c.FirstName,
    (SELECT COUNT(o.OrderID)
     FROM Sales.Orders o
     WHERE o.CustomerID = c.CustomerID) AS OrderCount
FROM Sales.Customers c

 --------------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- TIP 14 : USE UNION INSTEAD OF OR IN JOINS
 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- Bad Practice (OR has poor performance in this context)
 SELECT o.OrderID, c.FirstName
 FROM Sales.Customers c
 INNER JOIN Sales.Orders o
 ON c.CustomerID = o.CustomerID
 OR c.CustomerID = o.SalesPersonID
-- Better Practice
 SELECT o.OrderID, c.FirstName
 FROM Sales.Customers c
 INNER JOIN Sales.Orders o
 ON c.CustomerID = o.CustomerID
 UNION
 SELECT o.OrderID, c.FirstName
 FROM Sales.Customers c
 INNER JOIN Sales.Orders o
 ON c.CustomerID = o.SalesPersonID

  --------------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- TIP 15 : CHECK FOR NESTED LOOPS AND USE SQL HINTS WHEN NECESSARY
 -----------------------------------------------------------------------------
 -----------------------------------------------------------------------------
 -- Need to check on the execution plan
 -- If Nested Loops are being used (especially for big tables), force a change to a HASH FUNCTION

 -- Execution Plan will show a nested loop (slow)
 SELECT o.OrderID, c.FirstName
 FROM Sales.Customers c
 INNER JOIN Sales.Orders o
 ON c.CustomerID = o.CustomerID

 -- Good Practice esp for joining Big Tables and Small Tables
 SELECT o.OrderID, c.FirstName
 FROM Sales.Customers c
 INNER JOIN Sales.Orders o
 ON c.CustomerID = o.CustomerID
 OPTION (HASH JOIN)

 ----------------------------------------------------------------------------------
 ---------------------------------------------------------------------------------
 -- TIP 16 : USE UNION ALL INSTEAD OF USING UNION IF DUPLICATES ARE ACCEPTABLE
 --------------------------------------------------------------------------------
 --------------------------------------------------------------------------------
 -- Bad Practice
 SELECT CustomerID FROM Sales.Orders
 UNION
 SELECT CustomerID FROM Sales.OrdersArchive
 -- Best Practice
 SELECT CustomerID FROM Sales.Orders
 UNION ALL
 SELECT CustomerID FROM Sales.OrdersArchive

 ----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 17 : USE UNION ALL + DISTINCT INSTEAD OF USING UNION IF DUPLICATES ARE NOT ACCEPTABLE
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- Bad Practice
 SELECT CustomerID FROM Sales.Orders
 UNION
 SELECT CustomerID FROM Sales.OrdersArchive
 -- Best Practice
 SELECT DISTINCT CustomerID
 FROM (
    SELECT CustomerID FROM Sales.Orders
    UNION ALL
    SELECT CustomerID FROM Sales.OrdersArchive
 ) AS CombinedData

 -- Best Practices for Aggregating Data
 ----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 17 : USE COLUMNSTORE INDEX FOR AGGREGATIONS ON LARGE TABLES
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- Convert your LARGE TABLE to a Clustered Columnstore Index

 
 ----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 18 : PRE-AGGREGATE DATA AND STORE IT IN A NEW TABLE FOR REPORTING
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- Stored my Aggregrated Data inside a table 
 SELECT MONTH(OrderDate) OrderYear, SUM(Sales) AS TotalSales
 INTO Sales.SalesSummary
 FROM Sales.Orders
 GROUP BY MONTH(OrderDate)
 
 -- You can easily select it later ; eg for faster reporting
 SELECT *
 FROM Sales.SalesSummary

 -- Best Practices for Subqueries
 ----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 19 : JOIN VS EXISTS VS IN FOR SUBQUERIES
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- Looking for OrderID and Sales of Customers only from USA (need the Customers and Orders Tables)
 -- JOIN (Best practice if the performance is equal to that of EXISTS)
SELECT o.OrderID, o.Sales
FROM Sales.Orders o
INNER JOIN Sales.Customers c
ON o.CustomerID = c.CustomerID
WHERE c.Country = 'USA'

-- EXISTS (Beeter Performance ; it stops at first match and avoids data duplication)
SELECT o.OrderID, o.Sales
FROM Sales.Orders o
WHERE EXISTS (
    SELECT 1
    FROM Sales.Customers c
    WHERE c.CustomerID = o.CustomerID
    AND c.Country = 'USA'
)
-- Bad Practice
-- IN - It processes and evaluates all rows. It lacks an early exit mechanism
SELECT o.OrderID, o.Sales
FROM Sales.Orders o
WHERE o.CustomerID IN (
    SELECT CustomerID
    FROM Sales.Customers
    WHERE Country = 'USA'
)

----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 20 : AVOID REDUNDANT LOGIC IN YOUR QUERY
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- Example of Redundancy (Bad Practice)
 -- Bad Practice
SELECT EmployeeID, FirstName, 'Above Average' Status
FROM Sales.Employees
WHERE Salary > (SELECT AVG(Salary) FROM Sales.Employees)
UNION ALL
SELECT EmployeeID, FirstName, 'Below Average' Status
FROM Sales.Employees
WHERE Salary < (SELECT AVG(Salary) FROM Sales.Employees)

-- Good Practice
SELECT
    EmployeeID,
    FirstName,
    CASE
        WHEN Salary > AVG(Salary) OVER () THEN 'Above Average'
        WHEN Salary < AVG(Salary) OVER () THEN 'Below Average'
        ELSE 'Average'
    END AS Status
FROM Sales.Employees

-- Best Practices of Creating Tables (DDL)
----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 21 : AVOID DATA TYPES VARCHAR & TEXT
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- Better to use VARCHAR than TEXT

 ----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 22 : AVOID USING (MAX) ; UNNECESSARILY LARGE LENGTHS IN DATA TYPES
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- Analyze your data to protect the size of each volumn eg VARCHAR (50) is better than VARCHAR(255)

 ----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 23 : USE THE NOT NULL CONSTRAINT WHERE APPLICABLE
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------

 ----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 24 : ENSURE ALL YOUR TABLES HAVE A CLUSTERED PRIMARY KEY
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------

 ----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 25 : CREATE NONCLUSTERED INDEX FOR FOREIGN KEYS THAT ARE USED FREQUENTLY 
 -- Foreign Keys important to connect and join tables
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------

 -- Best Practices for Indexing
 ----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 26 : AVOID OVER INDEXING
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------

 ----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 27 : DROPPED UNUSED INDEXES
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------

 ----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 28 : UPDATE STATISTICS (WEEKLY)
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------

 ----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 29 : REORGANIZE & REBUILD INDEXES (WEEKLY)
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------

 ----------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------
 -- TIP 30 : PARTITION LARGE TABLES (FACTS) TO IMPROVE PERFORMANCE 
 --------------------------------------------------------------------------------------------
 --------------------------------------------------------------------------------------------

 -- FOCUS ON WRITING CLEAR QUERIES
 -- OPTIMIZE PERFORMANCE ONLY WHEN NECESSARY
 -- ALWAYS TEST USING EXECUTION PLAN