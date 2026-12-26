 -- DB TABLE - A table is a structured collection of data (with rows and columns), similar to a spreadsheet/grid (Excel)
 -- Table Types;
 -- Permanent tables (data lives forever in the db) - two ways to create them ; CREATE/INSERT (creating your table then inserting data) or CTAS (Create Table AS Select)
 -- Temporary tables (Temp tables) (data lives only during the session) - store intermediate results in temporary storage within the db during the session. The db will drop all temporary tables once the session ends
 -- session (time between connecting and disconnecting the db)
 -- CTAS - Create a new table based on the result of an SQL Query
 -- CTAS optimize performance, esp if using views will take longer to execute. Also creates a snapshot to analyze bugs and data issues.
 -- Adv of temp tables is the automatic cleanup of data after a session ends (as long as the queries are not much important)


 -- Creating a table using CTAS
 -- Create a table that shows the total number of orders for each month
 select
	 DATENAME (month, OrderDate) as OrderMonth,
	 count(OrderID) as TotalOrders
INTO Sales.MonthlyOrders -- this line makes the query become a DDL Statement
 from Sales.Orders;

 select *
 from Sales.MonthlyOrders
 group by datename(month, OrderDate);

 -- IF YOU WANT TO MAKE CHANGES ON YOUR CTAS, YOU WILL NEED TO DROP AND RECREATE IT (can use T-SQL to drop it)

 -- TEMP DB
 -- STEP1: Loading data to temp table
 select *
 INTO #Orders
 from Sales.Orders;
 -- STEP2: Transforming data in temp table
DELETE from #Orders
WHERE OrderStatus = 'Delivered';

select *
from #Orders;

-- You can save this temp db into your SalesDB in case you will want to access it later after disconnecting from your server
-- STEP2: Loading TEMP table into permanent table
select *
INTO Sales.OrdersTest
from #Orders;


