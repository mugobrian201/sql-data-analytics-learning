-- List all indexes on a specific table
sp_helpindex 'Sales.DBCustomers'

-- 'Sys' System Schema - Contains metadata about database tables, views, indexes etc

-- INDEX MANAGEMENT
-- 1. Monitor Index Usage
-- Checking metadata about indexes
SELECT
	tbl.name AS TableName,
	idx.name AS IndexName,
	idx.type_desc AS IndexType,
	idx.is_primary_key AS IsPrimaryKey,
	idx.is_unique AS IsUnique,
	idx.is_disabled AS IsDisabled,
	s.user_seeks,
	s.user_scans,
	s.user_lookups,
	s.user_updates,
	COALESCE(s.last_user_seek, s.last_user_scan) LastUpdate
FROM sys.indexes idx
JOIN sys.tables tbl
ON idx.object_id = tbl.object_id
LEFT JOIN sys.dm_db_index_usage_stats s
ON s.object_id = idx.object_id
AND s.index_id = idx.index_id
ORDER BY tbl.name, idx.name

-- Dynamic Management View (DMV) - provides real-time insights into Database Performance and system health
select * from sys.dm_db_index_usage_stats

-- IMPORTANT NOTE ; CHECK INDEX USAGE BEFORE DOING YOUR PROJECT (will improve write performance and save storage)

-- 2. Monitor Missing Indexes
select * from sys.dm_db_missing_index_details

-- 3. Monitor Duplicate Indexes
SELECT
	tbl.name AS TableName,
	col.name AS IndexColumn,
	idx.name AS IndexName,
	idx.type_desc AS IndexType,
	COUNT(*) OVER (PARTITION BY tbl.name, col.name) ColumnCount
FROM sys.indexes idx
JOIN sys.tables tbl ON idx.object_id = tbl.object_id
JOIN sys.index_columns ic ON idx.object_id = ic.object_id AND idx.index_id = ic.index_id
JOIN sys.columns col ON ic.object_id = col.object_id AND ic.column_id = col.column_id
ORDER BY ColumnCount DESC
-- 4. Update Statistics
SELECT
    SCHEMA_NAME(t.schema_id) AS SchemaName,
    t.name AS TableName,
    s.name AS StatisticName,
    sp.last_updated AS LastUpdate,
    DATEDIFF(day, sp.last_updated, GETDATE()) AS LastUpdatedDay,
    sp.rows AS [Rows],
    sp.modification_counter AS ModificationsSinceLastUpdate
FROM sys.stats AS s
JOIN sys.tables AS t
    ON s.object_id = t.object_id
CROSS APPLY sys.dm_db_stats_properties(s.object_id, s.stats_id) AS sp
ORDER BY
    sp.modification_counter DESC;

-- Updating Statistics
-- Good for weekly job to update statistics on weekends ; After Migrating Dat
UPDATE STATISTICS Sales.DBCustomers _WA_Sys_00000001_14270015

UPDATE STATISTICS Sales.DBCustomers

EXEC sp_updatestats

-- 5. Monitor Fragmentations (Unused spaces in data pages; Data pages are out of order)
-- Fragmentation Methods ; 
-- Reorganize ; Defragments leaf nodes to keep them sorted ; 'Light' Operation
-- Rebuild ; Recreates Index from Scratch ; 'Heavy' Operation

SELECT *
FROM sys.dm_db_index_physical_stats (DB_ID(), NULL, NULL, NULL, 'LIMITED')

-- IMPORTANT NOTE ON avg_fragmentation_in_percent (It indicates how out-of-order pages are within the index)
-- 0% means no fragmentation (perfect)
-- 100% means index is completely fragmented (out of order)
SELECT
    tbl.name AS TableName,
    idx.name AS IndexName,
    s.avg_fragmentation_in_percent,
    s.page_count
FROM sys.dm_db_index_physical_stats(DB_ID(), NULL, NULL, NULL, 'LIMITED') AS s
INNER JOIN sys.tables AS tbl
    ON s.object_id = tbl.object_id
INNER JOIN sys.indexes AS idx
    ON idx.object_id = s.object_id
    AND idx.index_id = s.index_id
ORDER BY s.avg_fragmentation_in_percent DESC;
-- WHEN TO DEGRAGMENT?
-- <10% - NO ACTION NEEDED
-- 10-30% - Reorganize
-- >30% - Rebuild

-- How to REORGANIZE
ALTER INDEX idx_Customers_Country ON Sales.Customers REORGANIZE

-- How to REBUILD
ALTER INDEX idx_Customers_Country ON Sales.Customers REBUILD