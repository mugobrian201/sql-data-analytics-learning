-- Aggregation Functions
select 
COUNT(*) as TotalCustomers,
SUM(Score) as TotalScores,
AVG(Score) as AvgScore,
MAX(Score) as MaximumScore,
MIN(Score) as MiinimumScore
from Sales.Customers;
