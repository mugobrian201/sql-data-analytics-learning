-- Unique Index - ensures no duplicate values exists in a specific column 
-- Benefits - enforces uniqueness ; slightly increase query performance
-- Writing a unique index is slower than non-unique
-- Reading from a unique index is faster than non-unique
-- Default is  non-unique
-- IMPORTANT NOTE : Duplicates in the columns will prevent creating a unique index

select *
from Sales.Products;

CREATE UNIQUE NONCLUSTERED INDEX idx_Products_Category
ON Sales.Products (Category) -- no need to create unique indexes here

CREATE UNIQUE NONCLUSTERED INDEX idx_Products_Product
ON Sales.Products (Product)


-- Filtered Index
-- An index that includes only rows meeting the specified conditions
-- Benefits - Targeted Optimization (thus improving query performance) ; Reduce sotrage (less data in the index)
-- IMPORTANT NOTES; - You cannot create a filtered index on a clustered index
				--    You cannot create a filtered index on  columnstore index
-- Basic query
select *
from Sales.Customers
where Country = 'USA';

CREATE NONCLUSTERED INDEX idx_Customers_Country
ON Sales.Customers (Country)
where Country = 'USA';

