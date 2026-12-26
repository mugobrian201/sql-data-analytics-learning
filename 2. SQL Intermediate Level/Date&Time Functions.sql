-- GETDATE() functions and how to hardcode using strings
select
OrderID,
OrderDate,
Shipdate,
CreationTime,
'2026-11-12' HardCode,
getdate() CurrentDateColumn
from Sales.Orders;

-- Part Extraction
-- Extracting Year, Month, Date
select
orderid,
CreationTime,
YEAR(CreationTime) Year,
MONTH(CreationTime) Month,
DAY(CreationTime) Date
from Sales.Orders;

-- DATEPART() Function
select
orderid,
CreationTime,
DATEPART(YEAR, CreationTime) Year_dp,
DATEPART(MONTH, CreationTime) Month_dp,
DATEPART(DAY, CreationTime) Day_dp, -- Datatype is an integer
DATEPART(HOUR, CreationTime) Hours_dp,
DATEPART(MINUTE, CreationTime) Minutes_dp,
DATEPART(SECOND, CreationTime) Seconds_dp,
DATEPART(Quarter, CreationTime) Quarter_dp,
DATEPART(week, CreationTime) Week_dp
from Sales.Orders;

-- DATENAME()
-- Difference between DATENAME() and DATEPART() is that for DATENAME() any of its numbers is of a string datatype 
select 
orderid,
CreationTime,
DATENAME(MONTH, CreationTime) MonthName,
DATENAME(MONTH, CreationTime) MonthName,
DATENAME(WEEKDAY, CreationTime) DayOfTheWeek,
DATENAME(DAY, CreationTime) Day_dn -- Datatype is a string
from Sales.Orders;


-- DATETRUNC()
select
orderid,
CreationTime,
DATETRUNC(minute, CreationTime) as minute_dt,
DATETRUNC(HOUR, CreationTime) as hour_dt,
DATETRUNC(month, CreationTime) as month_dt,
DATETRUNC(year, CreationTime) as year_dt
from Sales.Orders;

-- Example of using DATETRUNC() for Analysis
select
DATETRUNC(month, CreationTime) as Creation,
COUNT(*)
from Sales.Orders
group by DATETRUNC(month, CreationTime);

-- EOMONTH()
select 
OrderID,
CreationTime,
EOMONTH(CreationTime) EndofMonth,
CAST (DATETRUNC (month, CreationTime) as DATE) StartofMonth --Trick to getting StartOfMonth
from Sales.Orders;


-- How many orders were placed each year?
select 
DATEPART(Year, OrderDate) as Year,
COUNT(*) as NumberOfOrders
from Sales.Orders
GROUP BY DATEPART(Year, OrderDate);

-- how many orders were placed each month
select
DATENAME (month, OrderDate) as Month,
COUNT(*) as TotalOrders
from Sales.Orders
GROUP BY DATENAME (month, OrderDate);

-- Show all orders that were placed during the month of February
select
*
from Sales.Orders
where MONTH (OrderDate) = 2; -- Best Practice instead of DATENAME which will return a string


-- DATE CALCULATIONS
-- DATEADD()
select
OrderID,
OrderDate,
DATEADD (month, 3, OrderDate) as ThreeMonthsLater,
DATEADD (year, 2, OrderDate) as TwoYearsLater,
DATEADD (day, -10, OrderDate) as TenDaysBefore
from Sales.Orders;

-- DATEDIFF()
-- Find the average shipping duration in days for each month
select 
MONTH(OrderDate) as OrderMonth,
AVG(DATEDIFF (DAY, OrderDate, ShipDate)) as AverageShippingDuration
from Sales.Orders
GROUP BY MONTH(OrderDate);

-- Find the number of days between each order and previous order Time Gap Analysis
select 
orderid,
OrderDate as CurrentOrderDate,
LAG(OrderDate) over (ORDER BY OrderDate) as PreviousOrderDate,
DATEDIFF(DAY, LAG(OrderDate) over (ORDER BY OrderDate), OrderDate) as Difference
from Sales.Orders;



-- Calculate the current age of employees
select 
BirthDate,
DATEDIFF (Year, BirthDate, GETDATE()) as EmployeAge
from sales.Employees;

-- ISDATE()
Select
OrderDate,
ISDATE(2026-09-22)
from sales.Orders;






