-- LEAD () - Allows you to access a value from the next row within a window
-- LAG() - Allows you to access a value from the previous row within a window

-- Analyze the month over month (MoM) performance by finding the percentage change in sales between current and previous month
-- (Good use case for TIME SERIES ANALYSIS; YoY, MoM)
select 
*,
CurrentMonthSales - PreviousMonthSales as MoM_Change,
ROUND(CAST((CurrentMonthSales - PreviousMonthSales) AS FLOAT)/PreviousMonthSales * 100, 2)
FROM (
select
MONTH(OrderDate) as OrderMonth, 
SUM(Sales) as CurrentMonthSales,
LAG(SUM(Sales)) OVER (ORDER BY MONTH(OrderDate)) as PreviousMonthSales
from Sales.Orders
GROUP BY MONTH(OrderDate))t;


-- Customer Retention Analysis
-- Analyze customer loyalty by ranking customers based on the average number of days between orders
select
CustomerID,
AVG(DaysUntilNextOrder) as AvgDays,
RANK() OVER(Order By COALESCE(AVG(DaysUntilNextOrder), 99999)) as RankAvg
FROM(
select
	OrderID,
	CustomerID,
	OrderDate as CurrentOrderDate,
	LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate) as NextOrder,
	DATEDIFF(day, OrderDate, LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate)) as DaysUntilNextOrder
from Sales.Orders)t
GROUP BY CustomerID


-- FIRST_VALUE() - Access a value from the first row within a window
-- LAST_VALUE() - Access a value from the last row within a window
--	Default for both ; RANGE BTW UNBOUNDED PRECEDING AND CURRENT ROW
-- LAST_VALUE() - the only function from all window functions that you cannot use the default frame definition (customize your frame window to get a good effect of this function)
-- ie ROWS BTW CURRENT ROW AND UNBOUNDED FOLLOWING as your frame clause for LAST_VALUE()

-- Find the lowest and highest sales for each product
select 
ProductID, 
Sales,
FIRST_VALUE(Sales) OVER(PARTITION BY ProductID Order By Sales) as LowestSalesForEachProduct,
LAST_VALUE(Sales) OVER(PARTITION BY ProductID Order By Sales ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) as HighestSalesForEachProduct,
MIN(Sales) OVER(PARTITION BY ProductID) as LowestSales,
MAX(Sales) OVER(PARTITION BY ProductID) as HighestSales,
Sales - FIRST_VALUE(Sales) OVER(PARTITION BY ProductID Order By Sales) as SalesDifference -- good for comparison analysis
from Sales.Orders;
-- From above you can order sales by DESC from the first value function and get the highest sales
-- Can also use the MIN() MAX() Functions








