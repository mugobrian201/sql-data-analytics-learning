-- Find the Average Scores for Customers
-- One of the scores is NULL (Need to handle the NA before aggregation)
-- NULL FUNCTIONS (ISNULL, COALESCE, NULLIF, IS (NOT) NULL
select
AVG(COALESCE(Score, 0)) as NewScores
from Sales.Customers;


-- Display the full name of customers in a single field by merging their first and last names, and add 10 bonus points to each customer's score
select
CustomerID,
FirstName,
LastName,
Score,
FirstName + ' ' + COALESCE(LastName, '') as FullName,
COALESCE(Score,0) + 10 as NewScores
from Sales.Customers;

-- Sort the customers from lowest to highest scores, with nulls appearing last
-- Can Replace NULL Values with a big number (LAZY AND NOT PROFESSIONAL)
-- Can also replace USING CASE WHEN
select
CustomerID,
Score
from Sales.Customers
Order by CASE WHEN Score IS NULL THEN 1 ELSE 0 END;


-- NULLIF()
select
score,
NULLIF(score, '')
from Sales.Customers;

-- Find the sales price for each order by dividing sales by quantity
select 
OrderID,
Sales,
Quantity,
Sales/NULLIF(Quantity, 0) as Price
from Sales.Orders;

-- IS (NOT) NULL() 
-- Returns Booleans (True or False)
-- Identify the customers who have no scores
select *
from Sales.Customers
where Score IS NULL;

-- Show customers who have scores
select *
from Sales.Customers
where Score IS NOT NULL;

-- List all details for customers who have not placed any orders
select c.*, o.OrderID, o.OrderDate, o.OrderStatus
from Sales.Customers AS c
LEFT JOIN Sales.Orders AS O
ON c.CustomerID = o.CustomerID
where o.CustomerID IS NULL;


-- DATA POLICIES
-- Use Policy2 (Better for storage, but when presenting use 3) or 3 (WHEN REPORTING, BEFORE SHOWING YOUR WORK TO USERS) depending with the context
WITH Orders AS (
SELECT 1 Id, 'A' Category UNION
SELECT 2, NULL  UNION
SELECT 3,   ''  UNION
SELECT 4, '  '
)
SELECT
*,
TRIM(Category) Policy1,
NULLIF(TRIM(Category), '') Policy2,
COALESCE(NULLIF(TRIM(Category), ''), 'unknown') Policy3
FROM Orders