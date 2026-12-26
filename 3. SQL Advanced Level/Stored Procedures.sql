-- Stored Procedure (SP)
-- Take an example of you going to the same coffee shop every morning before work and ordering the same drink every singe day
-- Instead of constantly repeating that drink every single time, you'll be going to the coffee shop and say
-- 'I want the usual'
-- Stored Procedures can help put SQL Statements together in one place/frame/program (the SQL Statements that you seem to repeat day in day out)
-- Stored inside the database ; so you just execute the stored procedure and get all the SQL Statements you have stored inside the SP 
-- The SQL Statements will be returned exactly in the order you have defined
-- Minimizes human errors  ; makes work easier

-- DO NOT BUILD PROJECTS USING SP ; USE PYTHON INSTEAD ESP IN BIG PROJECTS (BARAA'S OPINION)


-- Step 1 ; Write a Query
-- For US Customers, Find the total number of customers and the average score
select 
	count(*) TotalCustomers, 
	AVG(Score) AvgScore
from Sales.Customers
where Country = 'USA';
 
-- Need to store the above query somewhere to prevent rewriting it over and over

-- Step 2 : Turning the Query into a stored procedure
CREATE PROCEDURE GetCustomerSummary AS
BEGIN
SELECT
	count(*) TotalCustomers, 
	AVG(Score) AvgScore
FROM Sales.Customers
WHERE Country = 'USA'
END

-- Step 3 : Execute the SP
EXEC GetCustomerSummary


-- SP Parameters
-- They are placeholders used to pass values as input from the caller to the procedure allowing dynamic data to be processed
-- Say you have another task of finding the total number of customers as well as their average score, but in this case, it is for US Customers
-- Note that this will involve repitition where the only change you will make is on the filter part and choose Germany instead of USA
-- In programming, IMPORTANT NOTE, avoid Repetition ; IF YOU NOTICE REPEATED CODE IN YOUR PROJECT, IT IS A SIGN THAT YOUR CODE CAN BE IMPROVED

-- Step 1 ; Go back to your initial code and define a parameter
-- Note that the @Country can be used anywhere in your query
-- You can also decide to pick a default, eg Customers from USA whenever you have not defined your parameter
-- that is ; ALTER PROCEDURE GetCustomerSummary @Country NVARCHAR(50) = 'USA'
ALTER PROCEDURE GetCustomerSummary @Country NVARCHAR(50)
AS
BEGIN
-- Find the total number of customers and their avg score (depending on the countries they are from)
SELECT
	count(*) TotalCustomers, 
	AVG(Score) AvgScore
FROM Sales.Customers
-- Step 2 ; Use the Parameter
WHERE Country = @Country;

-- Find the total number of orders and total sales
select 
COUNT(OrderID) as TotalOrders,
SUM(Sales) as TotalSales
from Sales.Orders o
JOIN Sales.Customers c
ON c.CustomerID = o.CustomerID
WHERE c.Country = @Country;
END

-- Execute the SP
-- Main change you will make is here, depending on which customers you want
-- Will make your work reusable and dynamic
EXEC GetCustomerSummary	@Country = 'Germany'


-- SP MULTIPLE QUERIES / SQL STATEMENTS
-- Find the total number of orders and total sales , Customers in USA and Germany
select 
COUNT(OrderID) as TotalOrders,
SUM(Sales) as TotalSales
from Sales.Orders o
JOIN Sales.Customers c
ON c.CustomerID = o.CustomerID
WHERE c.Country = 'USA'
-- Need to store the above query inside an SP
-- NOTE; If you have multiple SQL Statements inside an SP, add a semicolon at the end of each SQL statement


-- SP Variables
-- Placeholders used to store values to be used later in the procedure
-- Note that Parameters pass values into a SP or return values back to the caller
-- Variables temporarily store and manipulate data during its execution 

ALTER PROCEDURE GetCustomerSummary @Country NVARCHAR(50) = 'USA'
AS
BEGIN

-- Step 1 : Declare Variables (usually at the start of your SP)
DECLARE @TotalCustomers INT, @AvgScore FLOAT;

-- Step 2 : Assign Values to Variables
-- Note that you can use the variables anywhere in the SP
SELECT
	@TotalCustomers = COUNT(*), 
	@AvgScore = AVG(Score) 
FROM Sales.Customers
WHERE Country = @Country;
-- Step 3; Assigning the variables
PRINT 'Total Customers from ' + @Country + ':' + CAST(@TotalCustomers AS NVARCHAR); -- In the print EVERYTHING should be in the form of a string
PRINT 'Average Score from ' + @Country + ':' + CAST(@AvgScore AS NVARCHAR) ;

select 
COUNT(OrderID) as TotalOrders,
SUM(Sales) as TotalSales
from Sales.Orders o
JOIN Sales.Customers c
ON c.CustomerID = o.CustomerID
WHERE c.Country = @Country;
END
GO

EXEC GetCustomerSummary;
EXEC GetCustomerSummary @Country = 'Germany'


-- SP Control Flow -IF ELSE-
-- Handle NULLS before aggregating to ensure accurate results

ALTER PROCEDURE GetCustomerSummary @Country NVARCHAR(50) = 'USA'
AS
BEGIN
-- Error Handling
BEGIN TRY
DECLARE @TotalCustomers INT, @AvgScore FLOAT;
-- Prepare and clean up data (Checking Nulls)
-- SELECT 1 FROM Sales.Customers WHERE Score IS NULL AND Country = 'USA' -- If sth is returned, it means there are nulls
IF EXISTS (SELECT 1 FROM Sales.Customers WHERE Score IS NULL AND Country = @Country)
BEGIN
	PRINT('Updating NULL Scores to 0');
	UPDATE Sales.Customers
	SET Score = 0
	WHERE Score IS NULL AND Country = @Country;
END

ELSE
BEGIN
	PRINT ('No NULL Scores Found')
END;
-- Generating Reports 
SELECT
	@TotalCustomers = COUNT(*), 
	@AvgScore = AVG(Score) 
FROM Sales.Customers
WHERE Country = @Country;
-- Step 3; Assigning the variables
PRINT 'Total Customers from ' + @Country + ':' + CAST(@TotalCustomers AS NVARCHAR); -- In the print EVERYTHING should be in the form of a string
PRINT 'Average Score from ' + @Country + ':' + CAST(@AvgScore AS NVARCHAR) ;

select 
COUNT(OrderID) as TotalOrders,
SUM(Sales) as TotalSales
from Sales.Orders o
JOIN Sales.Customers c
ON c.CustomerID = o.CustomerID
WHERE c.Country = @Country;

END TRY
BEGIN CATCH
	PRINT ('An error occurred.')
	PRINT ('Error Message: ' + ERROR_MESSAGE());
	PRINT ('Error Number: ' + CAST(ERROR_NUMBER() AS NVARCHAR));
	PRINT ('Error Line: '+CAST(ERROR_LINE() AS NVARCHAR));
	PRINT ('Error Procedure ' + ERROR_PROCEDURE());
END CATCH
END

EXEC GetCustomerSummary;
EXEC GetCustomerSummary @Country = 'Germany'


-- SP Error Handling -Try Catch-





