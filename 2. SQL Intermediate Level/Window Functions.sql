-- WINDOW FUNCTIONS
-- Perform calculations on aspecific subset of data, without losing the level of details of rows
-- Group by is for simple aggregations
-- Window fxns is for aggregation + more details

-- Find the total sales across all orders
 select 
 SUM(Sales) as TotalSales
 from Sales.Orders;
 -- Find the total Sales for each Product
select
ProductID, SUM(Sales) as TotalSales
from Sales.Orders
group by ProductID;
 -- Find the total sales for each product
 -- Additionally provide details such as orderid, orderdate
select
ProductID, OrderID, OrderDate, SUM(Sales) OVER(PARTITION BY ProductID) as TotalSalesByProduct
from Sales.Orders;

-- Window Syntax example
-- AVG(Sales) OVER (PARTITION BY Category ORDER BY OrderDate ROWS UNBOUNDED PRECEDING)
-- Over Clause tells SQL that the function used is a window function and defines a window or subset of data


-- PARTITION BY (Quite similar to Group By ie divides rows into groups based on the columns)
-- You can Partition by single or combined columns

-- Find total sales across all orders and additionally provide details such as order id & order date
-- Over clause without using Partition by
select 
OrderID, OrderDate, SUM(Sales) OVER() as TotalSales
from Sales.Orders;

-- Find total sales for each product and additionally provide details such as order id & order date
-- Over Clause using Partition by
select 
OrderID, OrderDate, ProductID, SUM(Sales) OVER(PARTITION BY ProductID) as TotalSalesByProduct
from Sales.Orders;

-- Find total sales across all orders, totals sales for each product and additionally provide details such as order id & order date
-- Also find the total sales for each combination of product and order status
-- Showing flexibility of window functions
select 
OrderID,
OrderDate,
ProductID,
OrderStatus,
Sales, 
SUM(Sales) OVER() as TotalSales, 
SUM(Sales) OVER(PARTITION BY ProductID) as TotalSalesByProduct,
SUM(Sales) OVER(PARTITION BY ProductID, OrderStatus) as TotalSalesByProductAndStatus
from Sales.Orders;

-- Rank each order based on their sales from highest to lowest
-- Additionally provide details such as order id & order date
select 
OrderID, OrderDate, Sales, RANK() OVER(ORDER BY Sales DESC)
from Sales.Orders;

-- Window Frame
-- Defines a subset of rows within each window that is relevant for the calculation
-- FRAME CLAUSE CAN ONLY BE USED TOGETHER WITH ORDER BY CLAUSE
-- LOWER VALUE MUST BE BEFORE THE HIGHER VALUE

select 
OrderID,
OrderDate, 
OrderStatus,
Sales,
SUM(Sales) OVER(ORDER BY OrderDate ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING)
from Sales.Orders;

-- Rank Customers based on their total sales
select 
	CustomerID, 
	Sales, 
	RANK() OVER(Partition by CustomerID Order By Sales)
from Sales.Orders;
--  Rank Customers based on their total sales using GROUP BY (but will not be applicable because Group by clause cannot be used with the rank function)
select 
	CustomerID, 
	SUM(Sales) as TotalSales
from Sales.Orders
group by CustomerID;
-- Combining Rank with group by
select 
	CustomerID,
	SUM(Sales) as TotalSales, 
	RANK() OVER(Order By SUM(Sales) DESC) as RankCustomers
from Sales.Orders
Group by CustomerID;



-- RULES FOR WINDOW FUNCTIONS
-- WINDOW FXNS can only be used in Select and Order by clauses
-- CANNOT BE USED TO FILTER DATA, eg using Where, Group By, Having
-- Nesting window fxns is not allowed 
-- SQL execute window functions after WHERE Clause
-- Window fxns can be used together with GROUP BY in the same query, ONLY if the same columns are used
















 