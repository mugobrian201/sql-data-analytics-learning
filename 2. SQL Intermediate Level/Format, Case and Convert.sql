-- FORMAT, CONVERT AND CAST
select 
orderid,
creationtime,
FORMAT(creationtime, 'MM-dd-yyyy') USA_Format,
FORMAT(creationtime, 'dd') dd,
FORMAT(creationtime, 'ddd') ddd,
FORMAT(creationtime, 'dddd') dddd,
FORMAT(creationtime, 'MM') MM,
FORMAT(creationtime, 'MMM') MMM,
FORMAT(creationtime, 'MMMM') MMMM
from Sales.Orders;

-- Show CreationTime using the following format;
-- Day Wed Jan Q1 2025 12:34:56 PM
select
orderid,
creationtime,
'Day ' + FORMAT(Creationtime, 'ddd MMM ') + ' Q'+ DATENAME(quarter, Creationtime) + ' ' + FORMAT(CreationTime, 'yyyy hh:mm:ss tt') as CustomFormat
from Sales.Orders;


-- Formatting use case
-- Data Aggregation
 
-- CONVERT ()
SELECT
CreationTime,
CONVERT (TIME, CreationTime) AS [Datetime to Time CONVERT],
CONVERT (DATE, CreationTime) AS [DateTime to Date CONVERT],
CONVERT (varchar, CreationTime, 32) AS [USA Std. Style:32 CONVERT]
from Sales.Orders;


-- CAST()
select 
CreationTime,
CAST (CreationTime as Date) as DateTimeToDate 
from Sales.Orders;
