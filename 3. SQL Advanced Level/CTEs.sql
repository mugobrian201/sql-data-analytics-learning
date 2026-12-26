-- CTE (Common Table Expression) 
-- Temporary, named result set (virtual table) that can be used multiple times within your query to simplify and organize complex query
-- CTE enhances redability, modularity, reusability
-- CTE Types; Non-Recursive (Standalone CTE and Nested CTE) and Recursive ()
-- Non-Recursive is executed only once without any repetition
-- Recursive CTE is a self-referencing query that repeatedly processes data until a specific condition is met ; can also define the limit for iterations
-- YOU CANNOT USE THE ORDER BY CLAUSE DIRECTLY WITHIN THE CTE (even SUBQUERIES) BUT CAN BE USED IN THE MAIN QUERY
-- RETHINK AND REFACTOR YOUR CTEs BEFORE STARTING A NEW ONE (avoid over-using them)
-- DO NOT USE MORE THAN 5 CTEs IN ONE QUERY; OTHERWISE, YOUR CODE WILL BE HARD TO UNDERSTAND AND MAINTAIN


-- Standalone CTE is defined and used independently in the query. Does not rely on other CTEs or Queries
-- The Main Query is dependent (needs results from the CTE query so as to be executed)
-- Nested CTE is a CTE inside another CTE. It uses the result of another CTE, so it can't run independently ie 2nd CTE depending on the first CTE

-- Step 1 : Find the total sales per customer
WITH CTE_Total_Sales AS (
Select
CustomerID,
SUM(Sales) as TotalSales
FROM Sales.Orders
Group by CustomerID
)
-- Multiple Standalone CTEs
-- Step 2 : Find the Last OrderDate for each Customer
,CTE_Last_Order AS
(
Select
CustomerID,
MAX(OrderDate) AS LastOrderDate
FROM Sales.Orders
Group by CustomerID
)
-- Nested CTE
-- Step 3 : Rank Customers based on TotalSales per Customer
,CTE_Customer_Rank AS (
Select
CustomerID,
TotalSales,
RANK() OVER(ORDER BY TotalSales DESC) AS CustomerRank
from CTE_Total_Sales
)
-- Step 4 : Segment Customers Based on TotalSales
, CTE_Customer_Segment AS (
Select
CustomerID,
CASE WHEN TotalSales > 100 THEN 'High'
     WHEN TotalSales > 50 THEN 'Medium'
     ELSE 'Low'
END CustomerSegments
FROM CTE_Total_Sales    
)
-- Main Query
Select
c.CustomerID,
c.FirstName,
c.LastName,
cts.TotalSales,
clo.LastOrderDate,
ccr.CustomerRank,
ccs.CustomerSegments
from Sales.Customers c
LEFT JOIN CTE_Total_Sales cts
ON cts.CustomerID = c.CustomerID
LEFT JOIN CTE_Last_Order clo
ON clo.CustomerID = c.CustomerID 
LEFT JOIN CTE_Customer_Rank ccr
ON ccr.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_Segment ccs
ON ccs.CustomerID = c.CustomerID



-- Recursive CTEs
-- Generate a sequence of numbers from 1 to 20
WITH Series AS (
    -- Anchor Query
    select 
    1 AS MyNumber
    UNION ALL
    -- Recursive Query
    select
    MyNumber + 1
    from Series
    WHERE MyNumber < 20 -- Default is 100 but you can control using OPTION (MAXRECURSION ____)
)
-- MAIN QUERY
select *
from Series
-- OPTION (MAXRECURSION 10)


-- Show the employee Hierarchy by displaying each employee's level within the organization
WITH CTE_Emp_Hierarchy AS 
(
    -- Anchor Query
    select 
        EmployeeID,
        FirstName,
        ManagerID,
        1 AS Level
    from Sales.Employees
    WHERE ManagerID IS NULL
    UNION ALL
    -- Recursive Query
    select 
        e.EmployeeID,
        e.FirstName,
        e.ManagerID,
        Level +1
    from Sales.Employees as e
    INNER JOIN CTE_Emp_Hierarchy ceh
    ON e.ManagerID = ceh.EmployeeID
)
-- Main Query
Select 
* 
FROM CTE_Emp_Hierarchy