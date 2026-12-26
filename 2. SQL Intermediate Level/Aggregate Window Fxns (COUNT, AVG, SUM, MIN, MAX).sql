-- Find the total number of orders for each product
-- Important to note that count(*) also includes NULL values
-- But count(column) only counts the number of non-null values in a column
-- Count() also counts the number of values in a column regardless of their data types
-- Can be good to check for duplicates


-- Using Group By
select 
ProductID, Sum(Sales) as TotalSales, COUNT(*) OVER() as SalesByProduct 
from Sales.Orders
group by ProductID;

-- Without Group By
select 
OrderID, ProductID, Sales, COUNT(*) OVER(PARTITION BY ProductID) as TotalCount -- Count(1) is the same as Count(*)
from Sales.Orders;
-- Find the total number of orders
-- Find the total number of orders for each customer
-- Additionally provide details such as order id, order date
select
OrderID,
OrderDate,
CustomerID,
count(*) OVER() as TotalOrders,
count(*) OVER(Partition by CustomerID) as TotalOrdersByCustomer
from Sales.Orders;

-- Find the total number of customers
-- Find the total number of scores for customers
-- Additionally provide all customer details
select 
*,
count(*) OVER() as TotalCustomers,
count(Score) OVER() as TotalScores -- count(columnname) ignores nulls
from Sales.Customers;


-- Check whether the table 'orders' contains any duplicates
-- good to check on duplicates
select
OrderID, count(*) over(partition by OrderID)
from Sales.Orders;


-- SUM()
-- Accepts only numbers
-- Find total sales across all orders, total sales for each product and additionally provide details such as orderid and orderdate
select 
	OrderID,
	ProductID,
	OrderDate,
	Sales,
	sum(Sales) over() as TotalSales,
	sum(Sales) over(Partition by ProductID) as SalesByProduct
from Sales.Orders;


-- Find the percentage contribution of each product's sales to the total sales
select 
	OrderID,
	ProductID,
	OrderDate,
	Sales,
	sum(Sales) over() as TotalSales,
	ROUND (CAST (Sales AS Float) /sum(Sales) over() * 100, 1)
from Sales.Orders;


-- AVG()
-- Find the average sales across all orders
-- Find the average sales for each product providing additional details
-- Important to handle NULLS before doing average
select
OrderID, 
ProductID, 
Sales, 
avg(Sales) over() as AvgSales,
avg(Sales) over(Partition by ProductID) as AvgSalesByProduct
from Sales.Orders;

-- Find the average scores of customers
-- Provide additional details; CustomerID and LastName
select 
CustomerID, 
LastName, 
Score,
COALESCE(Score, 0) as CustomerScore,
avg(Score) over() as AvgScoresWithNull, 
avg(COALESCE(Score, 0)) over() as AvgScoresWithoutNull
from Sales.Customers;

-- Find all orders where sales are higher than the average sales across all orders
-- use of subqueries
select
*
from(
select 
OrderID, ProductID, Sales, avg(Sales) over() as AvgSales
from Sales.Orders
)t where Sales > AvgSales;

-- Alternatively (but will not feature any aggregation function on the first 'select')
-- Find all orders where sales are higher than the average sales across all orders
SELECT
    OrderID,
    ProductID,
    Sales
FROM Sales.Orders
WHERE Sales > (SELECT AVG(Sales) FROM Sales.Orders);

-- Find the highest and lowest sales for all orders and for each product
select 
	OrderID,
	ProductID,
	Sales,
	MAX (Sales) over() HighestSales,
	MIN (Sales) over() LowestSales,
	MAX (Sales) over(Partition by ProductID) as HighestSalesByProduct,
	MIN (Sales) over(Partition by ProductID) as LowestSalesByProduct
from Sales.Orders;


-- Show the employees with the highest salary
select 
*
from (
	select 
	*, 
	MAX(Salary) over() as HighestSalary 
from Sales.Employees)t where Salary = HighestSalary;

-- Find the deviation of each sale from both the minimum and maximum sales amounts
select 
	OrderID,
	Sales,
	MIN(Sales) over() as HighestSales,
	MAX(Sales) over() as LowestSales,
	Sales - MIN(Sales) over() as DeviationFromMin, 
	Sales - MAX(Sales) over() as DeviationFromMin
from Sales.Orders;

-- Running and Rolling Total
-- Aggregate sequence of members and aggregation is updated each time a new member is added (Analysis over time)
-- Running total aggregates all values from the beginning up to the current point without dropping off older data
-- Rolling total aggregates all values within a fixed time window (eg. 30 days). As new data is added, the oldest data point will be dropped

-- Examples
-- Here by  RUNNING TOTAL by default is ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
select 
	OrderID,
	ProductID,
	OrderDate, 
	Sales,
	sum(Sales) over(order by OrderDate) as RunningTotal,
	sum(Sales) over(order by OrderDate rows between 2 preceding and current row) as RollingTotal 
from Sales.Orders;


-- Calculate Moving Average of sales for each product over time
-- Calculate Moving Average of sales for each product over time, including only the next order
select 
	OrderID,
	ProductID,
	OrderDate, 
	Sales,
	avg(Sales) OVER(Partition by ProductID) as AvgByProduct,
	avg(Sales) OVER(Partition by ProductID order by OrderDate) as MovingAvg,
	avg(Sales) OVER(Partition by ProductID order by OrderDate ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) as RollingAvg
from Sales.Orders;
