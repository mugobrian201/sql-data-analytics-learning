-- INDEXING STRATEGY (this is Baraa's strategy, not the MUST DO strategy)
-- GOLDEN RULE :  AVOID OVERINDEXING (too many indexes can confuse execution plan) - less is more
-- Note that Indexes slow down write performance - when data is inserted, updated or deleted, 
-- database has to update indexes

-- Know your project (OLAP or OLTP)
-- OLAP - Both read and write transactions ; but mainly to optimize read performance 
-- For OLAP, best practice is to make all fact tables as COLUMNSTORE INDEX
-- OLTP - Both read and write transactions ; but mainly it is to optimize write performance
-- For OLTP, best practice is creating CLUSTERED INDEX for each Primary Key of the tables 

-- Also good to identify most important frequently used tables; most important columns (can use AI to help you)
-- Choose the right index  type then test it
-- Identify slow queries ; check execution plan ; choose the right index ; (Test) Compare Execution plans

-- Monitoring and Maintenance of the indexes ; index usage ; missing indexes ; monitoring Duplicate indexes and updating statistics ; monitor fragmentations