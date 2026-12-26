-- There is Integer-Based ranking for Top/Bottom Analysis, example Find Top 3 products - ROW_NUMBER(), RANK(), DENSE_RANK(), NTILE()
-- and Percentage-Based Ranking for Distribution Analysis, example Find Top 20% Products - CUME_DIST(), PERCENT_RANK()
-- RANK() - Expression MUST be empty, Partition By is optional but Order By is REQUIRED

-- ROW_NUMBER()
-- Assigns a unique number to each row. It does not handle ties -- Mostly used

-- RANK()
-- Assigns a rank to each row. It handles ties and leaves gaps in ranking

-- DENSE_RANK()
-- Assigns a rank to each row. It handles ties but does not leave gaps in ranking

-- Rank the orders based on their sales from highest to lowest using ROW_NUMBER()
select
	OrderID,
	ProductID,
	Sales, 
	ROW_NUMBER() OVER(Order By Sales DESC) as SalesRank_Row,
	RANK() OVER(Order By Sales DESC) as SalesRank_Rank,
	DENSE_RANK() OVER(Order By Sales DESC) as SalesRank_Dense
from Sales.Orders;

-- Find the top highest sales for each product (Use Case - TOP-N ANALYSIS for top performers to do Marketing)
select *
from (
select
	OrderID,
	ProductID,
	Sales, 
	ROW_NUMBER() OVER(Partition By ProductID Order By Sales DESC) as SalesRankByProduct
from Sales.Orders)t where SalesRankByProduct = 1;

-- Find the lowest two customers based on their total sales
-- Columns used in GROUP BY and WINDOW Function must be the same
select *
from(
select  
	CustomerID, 
	SUM(Sales) as TotalSales, 
	ROW_NUMBER() OVER(ORDER BY SUM(Sales)) as CustomerRankBySales
from Sales.Orders
group by CustomerID)t where CustomerRankBySales <=2; 

-- Assign Unique IDs to the rows of the 'Orders Archive' Table
-- Use Case, Helps assign UniqueIDs
-- Also good for paginating (Breaking down a large data into smaller, more manageable chunks)
select 
	ROW_NUMBER() OVER(Order By OrderID) as UniqueID,
	*
from Sales.OrdersArchive;

-- Use Case - Identify and Removes Duplicates to improve data quality
-- Identify Duplicate rows in the table 'Orders Archive' and return a clean result without any duplicates
-- If the rank exceeds 1, it indicates that the primary key is not unique
select *
from(
select
ROW_NUMBER() OVER(Partition By OrderID ORDER BY CreationTime DESC) as rn,
*
from Sales.OrdersArchive)t where rn = 1;

-- NTILE () 
-- Divides the rows into a specified number of approximately equal groups (Buckets)
-- Bucket Size = No. of Rows / No. of Buckets
-- SQL RULE - Larger groups come first
select 
OrderID,
Sales, 
NTILE(5) OVER (ORDER BY Sales DESC) as FiveBuckets,
NTILE(4) OVER (ORDER BY Sales DESC) as FourBuckets,
NTILE(3) OVER (ORDER BY Sales DESC) as ThreeBuckets,
NTILE(2) OVER (ORDER BY Sales DESC) as TwoBuckets,
NTILE(1) OVER (ORDER BY Sales DESC) as OneBuckets
from Sales.Orders; 

-- Use Cases for NTILE ()
-- Data Segmentation (For Data Analyst), ETL Processes and Load Balancing (for Data Engineer)
-- Divides a dataset into distinct subsets based on a certain criteria (Segmentation)
-- Segment all orders into 3 categories High, Medium and Low Sales
Select
*,
CASE WHEN ThreeBuckets = 1 THEN 'High'
	 WHEN ThreeBuckets = 2 THEN 'Medium'
	 WHEN ThreeBuckets = 3 THEN 'Low'
END SalesSegmentation
FROM (
Select 
OrderID,
Sales,
NTILE(3) OVER(ORDER BY Sales DESC) as ThreeBuckets
from Sales.Orders)t;

-- Equalizing Load
-- In order to export the data, divide the orders into 2 groups
select 
NTILE(2) OVER(Order by OrderID) as Buckets,
*
from Sales.Orders;

-- Percentage-Based Ranking (contribution of each value to the overall total)
-- CUME_DIST = (Position Nr(position of the value based on how you have ordered it))/Number of Rows) - Calculates the distribution of data points within a window
-- PERCENT_RANK = (Position Nr - 1 / Number of Rows - 1) - Calculates the relative position of each row 
-- SQL TIE RULE (The position of the last occurrence of the same value) and sme values share the same percentage-based rank
select 
	OrderID, 
	Sales, 
	CUME_DIST() OVER(ORDER BY Sales DESC),
	PERCENT_RANK() OVER(ORDER BY Sales DESC)
from Sales.Orders;

-- Find the products that fall within the highest 40% of the prices
select 
*, 
CONCAT(DistRank * 100, '%') as DistRankPerc
FROM(
select 
	*, 
	CUME_DIST() OVER(Order By Price DESC) as DistRank
from Sales.Products)t
WHERE DistRank <=0.4;

