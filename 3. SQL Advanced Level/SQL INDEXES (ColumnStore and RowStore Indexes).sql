-- ColumnStore Index - Table is split into multiple columns, and each column will be stored inside a data page
-- You will find values of a single column

-- RowStore Index - Table is split into multiple rows, and each group of rows will be stored inside a data page
-- Each column for each row will be stored together  
-- IMPORTANT NOTE; ROWSTORE is the default
-- IMPORTANT NOTE; You cannot specify columns in Clustered Index Columnstore

-- Creating a Clustered ColumnStore Index
-- But before creating,You cannot create more than one clustered index on table 'Sales.DBCustomers'. 
-- Need to consider dropping the idx_DBCustomers_CustomerID (Clustered) I had created earlier
DROP INDEX [idx_DBCustomers_CustomerID] ON Sales.DBCustomers

CREATE CLUSTERED COLUMNSTORE INDEX idx_DBCustomers_CS
ON Sales.DBCustomers;

DROP INDEX idx_DBCustomers_CS ON Sales.DBCustomers

-- IMPORTANT NOTE : You cannot create multiple columnstore indexes
-- IMPORTANT NOTE : You can only create one columnstore index for each table (you have to decide whether it is clustered on nonclustered)
-- Need to drop idx_DBCustomers_CS first (clustered) before you create idx_DBCustomers_CS_FirstName(non-clustered) or vv
CREATE NONCLUSTERED COLUMNSTORE INDEX idx_DBCustomers_CS_FirstName
ON Sales.DBCustomers (FirstName);

-- Storage Efficiency Ranking (Most efficiennt to Least Efficient)
-- 1. Columnstore Index
-- 2. Heap Table
-- 3. Rowstore Clustered Index


