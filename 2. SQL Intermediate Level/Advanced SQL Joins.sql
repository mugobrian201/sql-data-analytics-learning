-- left anti join
-- get all customers who have not placed any order
select *
from Sales.Customers as c
left join Sales.Orders as o
on c.CustomerID = o.CustomerID
where o.CustomerID is null;

-- right anti join
-- get all customers that have placed orders
select *
from Sales.Orders as o
right join Sales.Customers as c
on c.CustomerID = o.CustomerID
where o.ProductID is not null;

--left anti join (order is important)
-- get all orders without matching customers ie CustomerID is NULL
select *
from Sales.Orders o
left join Sales.Customers as c
on o.CustomerID = c.CustomerID
where c.CustomerID is null;

-- Full Anti Join
-- Find customers without orders and orders without customers
select *
from Sales.Customers as c
full join Sales.Orders as o
on c.CustomerID = o.CustomerID
where c.CustomerID is null or o.CustomerID is null;


-- get all customers along with their orders but only for customers who have placed an order 
-- without using inner join
select *
from Sales.Customers as c
full join Sales.Orders as o
on c.CustomerID = o.CustomerID
where o.OrderID is not null;  


-- Cross Joins
-- Generate all possible combinations of customers and orders
select *
from Sales.Customers


-- MultiJoins
-- Using SalesDB tables, Retrieve a list of all orders along with the related customer, product and employee details 
-- For each order, display: 
-- OrderID, Customer's Name, Product Name, Sales amount, Product Price, Salesperson's name
select 
	o.OrderID, 
	o.Sales, 
	c.FirstName as CustomerFirstName, 
	c.LastName as CustomerLastName, 
	c.CustomerID, 
	p.Product as ProductName, 
	p.Price, 
	e.FirstName as SalespersonFirstName
from Sales.Orders as o
left join Sales.Customers as c
on o.CustomerID = c.CustomerID
left join Sales.Products as p
on o.ProductID = p.ProductID
left join Sales.Employees as e
on o.SalesPersonID = e.EmployeeID;



