-- SQL Indexes
-- Index is a data structure that provides quick access to data, optimizing the speed of your queries 
-- Index Categories; Structure (Clustered and Non-Clustered Index)
				  -- Storage (Rowstore and Columnstore Index)
				  -- Functions (Unique and Filtered Index)
-- Trade-Off (Some indexes are better for reading, others for writing performance)
-- Page - The smallest unit of data storage in a database (8kb). Stores anything (Data, Metadata, Indexes etc)
-- Types; Data Page(96kb) and Index Page

-- Heap Structure - A table without clustered index 
-- Full Table Scan - Scans the entire table page by page and row by row, searching for data

-- Clustered Index (main one) 
-- B-TREE (Balance Tree) - Hierarchical structure storing data at leaves, to help quickly locate data (Root Node to Intermediate Nodes to Leaf Nodes)
-- Index Page - Stores key values (Pointers) to another page. It does not store the actual rows

-- Non-Clustered Index
-- It will not reorganize or change anything on the data page

-- Creating a new table from Sales.Customers (the idea is to create a new table without and index so that I can create a new index)
select *
INTO Sales.DBCustomers
from Sales.Customers;

select *
from Sales.DBCustomers  
where CustomerID = 1; -- currently in a heap structure (will do a full table scan)

-- Creating a Clustered Index
-- the idx_DBCustomers_CustomerID - important to arrange it properly for easier monitoring later on (idx then table name then the columnname you want to index)
-- IMPORTANT RULE - Only ONE clustered index can be created per table
CREATE CLUSTERED INDEX idx_DBCustomers_CustomerID
ON Sales.DBCustomers (CustomerID)

-- IF YOU WANT TO CHANGE THE INDEX YOU HAVE CREATED AS YOUR CLUSTERED INDEX, FIRST DROP YOUR INDEX
-- EXAMPLE IF YOU WANTED TO DROP CustomerID;
-- THE CODE : (DROP INDEX idx_DBCustomers_CustomerID ON Sales.DBCustomers)


-- Creating a Non-Clustered Index
-- Unlike Clustered Index, you can create multiple non-clustered indexes
-- Also Note that NONCLUSTERED is the default (There is no need of defining NONCLUSTERED)
CREATE INDEX idx_DBCustomers_LastName
ON Sales.DBCustomers (LastName)

CREATE INDEX idx_DBCustomers_FirstName
ON Sales.DBCustomers (FirstName)

-- Composite Index - An index with multiple columns inside the same index
-- IMPORTANT RULE - The columns of index order must match the order in your query
-- EXAMPLE
select *
from Sales.DBCustomers
WHERE country = 'USA' AND Score > 500

CREATE INDEX idx_DBCustomers_CountryScore
ON Sales.DBCustomers (Country, Score) -- Index order MUST match the order in your query

-- ABOVE follows the Leftmost Prefix Rule - Index works only if your query filters start 
-- from the first column in the index and follow its order
-- that is in this particular context, as long as you target the country column even if you will not include score

-- A better understanding of the leftmost prefix rule;
-- A, B, C, D
-- Index will be used if you select; 
-- A or -- A,B or -- A, B, C
-- Index will not be used if you select;
-- B or -- A,C or -- A, B, D 


