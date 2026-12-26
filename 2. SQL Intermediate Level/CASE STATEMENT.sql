-- CASE STATEMENT
-- Generate a report showing the total sales for each category;
-- High if sales higher than 50, Medium if sales btw 20 and 50, Low if sales equal or lower than 20
-- Sort the result from Highest to Lowest
select 
OrderID, Sales,
CASE
	WHEN Sales > 50 THEN 'High'
	WHEN Sales > 20 THEN 'Medium'
	ELSE 'Low'
END Category
from Sales.Orders
Order by Sales DESC;

-- SubQueries
select
Category,
SUM(Sales) as TotalSales
FROM(
	select 
	OrderID, Sales,
	CASE
		WHEN Sales > 50 THEN 'High'
		WHEN Sales > 20 THEN 'Medium'
		ELSE 'Low'
	END Category
	from Sales.Orders
)t
GROUP BY Category
Order by TotalSales DESC;

-- Retrieve employee details with gender displayed as full text
select
EmployeeID,
FirstName,
LastName,
Gender,
CASE
	WHEN Gender = 'M' then 'Male'
	WHEN Gender = 'F' then 'Female'
	ELSE 'Not Available'
END FullGenderName
from Sales.Employees;

-- Retrieve customers details with abbreviated country code
Select 
*,
CASE
	WHEN Country = 'Germany' THEN 'DE'
	WHEN Country = 'USA' THEN 'US'
	ELSE 'Unavailable'
END CountryAbbreviated
from Sales.Customers;

-- Find the average scores of customers and treat nulls as 0
-- And additional provide details such as CustomerID & LastName
-- Window Functions + COALESCE()
Select
CustomerID,
LastName,
Score,
COALESCE(Score, 0) as CleanScores,
AVG(COALESCE(Score, 0)) OVER() NewAvgScore,
AVG(Score) OVER() AvgCustomer
FROM Sales.Customers;

-- Alternatively;
Select
CustomerID,
LastName,
Score,
CASE
	WHEN Score IS NULL THEN 0
	ELSE Score
END ScoreClean,

AVG(CASE
	WHEN Score IS NULL THEN 0
	ELSE Score
END) OVER() AvgScoresClean,
AVG(Score) OVER() AvgScoresClean
FROM Sales.Customers;


-- Count how many times each customer has made and order with sales > 30
select 
c.CustomerID,	c.FirstName, COUNT(o.OrderID) as TotalSales
from Sales.Customers c
JOIN Sales.Orders o
ON o.CustomerID = c.CustomerID
WHERE o.Sales > 30
Group by c.CustomerID, c.FirstName;

-- Alternatively
SELECT 
c.CustomerID,	
c.FirstName, 
SUM(
CASE 
	WHEN o.Sales > 30 THEN 1 
	ELSE 0 END) as TotalSales
FROM Sales.Customers c
LEFT JOIN Sales.Orders o 
ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.FirstName;








