-- UNION
-- Combining data from employees and customers into one table
-- UNION removes duplicates
select
FirstName,
LastName
from Sales.Customers
UNION
select 
FirstName,
LastName
from Sales.Employees;

-- UNION ALL
-- Does not remove duplicates
select
FirstName,
LastName
from Sales.Customers
UNION ALL
select 
FirstName,
LastName
from Sales.Employees;

-- Except
-- Returns all distinct rows from the first query that are not in the second query
select
FirstName,
LastName
from Sales.Customers
EXCEPT
select 
FirstName,
LastName
from Sales.Employees;

-- Intersect
-- Matching rows from both queries
select
FirstName,
LastName
from Sales.Customers
INTERSECT
select 
FirstName,
LastName
from Sales.Employees;

-- Orders are stored in separate tables (Orders and OrdersArchive)
-- Combine all orders into one report without duplicates
select
'Orders' as SourceTable
,[OrderID]
,[ProductID]
,[CustomerID]
,[SalesPersonID]
,[OrderDate]
,[ShipDate]
,[OrderStatus]
,[ShipAddress]
,[BillAddress]
,[Quantity]
,[Sales]
,[CreationTime]
from Sales.Orders
UNION 
select
'OrdersArchive' as SourceTable
,[OrderID]
,[ProductID]
,[CustomerID]
,[SalesPersonID]
,[OrderDate]
,[ShipDate]
,[OrderStatus]
,[ShipAddress]
,[BillAddress]
,[Quantity]
,[Sales]
,[CreationTime]
from Sales.OrdersArchive
order by OrderID;