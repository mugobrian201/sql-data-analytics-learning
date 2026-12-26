-- SUBQUERY - A query inside the main query
-- Non-Correlated & Correlated Subquery (Dependancy)
-- Scalar Subquery, Row Subquery, Table Subquery (Result Types)
-- (Location/Clauses) - SELECT, FROM, JOIN, WHERE (Comparison and Logical Operators)

-- Result Types
-- Scalar Subquery - returns only one single value eg 3
SELECT
AVG(Sales) as SalesAvg
from Sales.Orders;
-- Row Subquery - returns Multiple Rows & Single Column
SELECT
CustomerID
FROM Sales.Orders;
-- Table Subquery - returns Multiple Rows & Multiple Columns
SELECT
*
FROM Sales.Orders;

-- Using Subquery in the FROM Clause - Used as a temporary table for the main query
-- Find the products that have a price higher than the average price of all products
-- MAIN QUERY
select
*
FROM
	-- SUBQUERY
	(select 
	ProductID,
	Price,
	AVG(Price) OVER() as AvgPrice
	from Sales.Products)t
WHERE Price > AvgPrice;

-- Rank Customers based on their total amount of sales
-- MAIN QUERY
select
*,
RANK() OVER(Order By TotalSales) as CustomerRank
FROM(
-- SUBQUERY
select 
CustomerID, SUM(Sales) as TotalSales
FROM Sales.Orders
GROUP BY CustomerID)t; 

-- SubQuery in the SELECT Clause
-- Used to aggregate data side by side with the main query's data, allowing for direct comparison
-- ONLY SCALAR SUBQUERIES ARE ALLOWED TO BE USED inside the subquery of a select clause (that is, only one value)

-- Show the ProductIDs, Product Names, prices and total number of orders
-- Main Query
select 
ProductID, Product, Price,
-- Subquery
(select count(*) FROM Sales.Orders) as TotalOrders
from Sales.Products;

-- SubQuery in the JOIN Clause
-- Used to prepare data (filtering or aggregation) before joining it with other tables

-- Show all customer details and find the total orders for each customer

-- Main Query
select 
c.*, 
o.TotalOrders from Sales.Customers c
LEFT JOIN (
-- Sub Query
	select 
	CustomerID, count(*) as TotalOrders
	from Sales.Orders
	Group by CustomerID) o
ON c.CustomerID = o.CustomerID;


-- SubQuery in WHERE Clause
-- Used for Complex filtering logic and makes query more flexible and dynamic
-- ONLY SCALAR SUBQUERIES ARE ALLOWED TO BE USED
-- Find products that have a price higher than the average price of all products
select 
ProductID, Price 
from Sales.Products 
where Price > (select AVG(Price) from Sales.Products);

-- SubQuery IN Operator
-- Checks whether a value matches any value from a list
-- SubQuery can be a list of multiple values

-- Show the details of orders made by customers in Germany
select 
*
from Sales.Orders 
where CustomerID IN (select CustomerID FROM Sales.Customers where Country = 'Germany')

-- Show the details of orders made by customers NOT IN Germany
select 
*
from Sales.Orders 
where CustomerID IN (select CustomerID FROM Sales.Customers where Country != 'Germany') 
-- Alternatively use NOT IN instead of IN

-- SubQuery ANY and ALL
-- ANY checks if a value matches ANY value within a list; Checks if a value is true for ATLEAST one of the values in a list

-- Find Female employees whose salaries are greater than the salaries of any male employees
select 
EmployeeID, FirstName, Salary
from Sales.Employees
WHERE Gender = 'F'
AND Salary > ANY (Select Salary from Sales.Employees where Gender = 'M');

-- ALL OPERATOR
-- Checks if a value matches ALL values within a list

-- Find female employees whose salaries are greater than the salaries of all male employees
select 
EmployeeID, FirstName, Salary
from Sales.Employees
WHERE Gender = 'F'
AND Salary > ALL (Select Salary from Sales.Employees where Gender = 'M');

-- EXISTS Operator
-- Checks if the subquery returns any rows

-- Show the details of orders made by customers in Germany
select 
*
from Sales.Orders o 
where EXISTS (select 1 FROM Sales.Customers c where Country = 'Germany' AND o.CustomerID = c.CustomerID)

-- Non-Correlated Subquery - a subquery that can run independently from the main query
-- Both queries are only executed once

-- Correlated Subquery - a subquery that relies on values from the main query
-- Main Query is executed first; If no result is executed from the SubQuery, it communicates with Main Query first before the final result
-- SubQueries in Correlated SubQueries cannot be executed on their own
 
-- Show all customer details and find the total orders for each customer
select *, (select count(*) from Sales.Orders o WHERE o.CustomerID = c.CustomerID) as TotalSales
from Sales.Customers c;
 
