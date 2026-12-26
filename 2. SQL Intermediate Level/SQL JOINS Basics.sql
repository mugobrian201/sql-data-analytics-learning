-- INNER JOIN (The order does not matter in this case)
-- Only checks data that is matching from both tables
SELECT 
	c.CustomerID,
	c.FirstName,
	o.OrderID,
	o.OrderStatus
FROM Sales.Customers as c -- assigning aliases for easier typing
INNER JOIN Sales.Orders as o
ON c.CustomerID = o.CustomerID;

-- LEFT JOIN (Order is important)
-- LEFT JOIN IS BETTER AND THE MOST USED COMPARED TO RIGHT JOIN
-- You mention the left table in the FROM clause
-- Returns all the data from the left table and only matching from the left
-- Get all customers along with their orders (if they have no orders = NULL)
SELECT *
FROM Sales.Customers as c
LEFT JOIN Sales.Orders as o
ON c.CustomerID = o.CustomerID;


-- RIGHT JOIN (Order is important)
-- You mention the Right table in the FROM clause
-- Returns all the data from the right table and only matching from the right
-- Get only customers with orders
SELECT *
FROM Sales.Customers as c
RIGHT JOIN Sales.Orders as o
ON c.CustomerID = o.CustomerID;

-- FULL JOIN (Order of the tables is not important)
-- Returns every column from both tables
SELECT *
FROM Sales.Customers as c
FULL JOIN Sales.Orders as o
ON c.CustomerID = o.CustomerID;