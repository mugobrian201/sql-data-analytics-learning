-- SQL PARTITIONING
-- Dividing Big Table into smaller partitions while still being treated as a single logical table | Optimizes Performance (whether reading or writing)
-- example ; Partitioning by year/month (will still be a single table)
-- Also good for parallel processing

-- 1. Creating a Partition Function
-- Partition Function defines the logic on how to divide you data into partitions - Based on Partition Key (Column, Region ....)
CREATE PARTITION FUNCTION PartitionByYear (DATE)
AS RANGE LEFT FOR VALUES ('2023-12-31', '2024-12-31', '2025-12-31')
-- Because I am using AS RANGE LEFT, my three boundaries create four partitions:
 -- Partition 1: <= 2023-12-31
 -- Partition 2: > 2023-12-31 and <= 2024-12-31
 -- Partition 3: > 2024-12-31 and <= 2025-12-31
 -- Partition 4: > 2025-12-31
 -- IMPORTANT NOTE ; 3 Boundaries = 4 Partitions = 4 Filegroups

-- Query List for all existing Partition Functions
-- Important to check on this before creating your first partition to just confirm if there is any
SELECT 
	name,
	function_id,
	type,
	type_desc,
	boundary_value_on_right
FROM sys.partition_functions

-- 2. FILEGROUPS
-- Logical Container of one or more data files to help organize partitons
ALTER DATABASE SalesDB ADD FILEGROUP FG_2023;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2024;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2025;
ALTER DATABASE SalesDB ADD FILEGROUP FG_2026;

-- How to remove/drop a filegroup
-- ALTER DATABASE SalesDB REMOVE FILEGROUP FG_2023;

-- Query lists for all existing filegroups
SELECT *
FROM sys.filegroups
WHERE type = 'FG'
-- The 'PRIMARY' output is the default filegroup where all objects of a database is stored

-- 3. Creating Data Files
-- Contains the actual data, stored physically in the database  (.ndf format)
-- Adding .ndf files to each filegroup
ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2023, -- Logical Name
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\P_2023.ndf' -- Path of the File
) TO FILEGROUP FG_2023;

ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2024, -- Logical Name
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\P_2024.ndf' -- Path of the File
) TO FILEGROUP FG_2024;

ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2025, -- Logical Name
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\P_2025.ndf' -- Path of the File
) TO FILEGROUP FG_2025;

ALTER DATABASE SalesDB ADD FILE
(
	NAME = P_2026, -- Logical Name
	FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\P_2026.ndf' -- Path of the File
) TO FILEGROUP FG_2026;

-- Checking the Metadata
SELECT
	fg.name AS FilegroupName,
	mf.name AS LogicalFileName,
	mf.physical_name as PhysicalFilePath,
	mf.size / 128 AS SizeInMB
FROM sys.filegroups fg
JOIN sys.masteR_files mf ON fg.data_space_id = mf.data_space_id
WHERE mf.database_id = DB_ID ('SalesDB') 

-- 4. Creating a Partition Scheme (Helps map each Partition Function to a File Group)
CREATE PARTITION SCHEME SchemePartitionByYear
AS PARTITION PartitionByYear
TO (
	FG_2023, FG_2024, FG_2025, FG_2026 -- Note; Sort the filegroups according to the results of the Function's Partitions
)

-- Query Lists for all Partition Scheme
-- Query lists all Partition Scheme
SELECT
    ps.name AS PartitionSchemeName,
    pf.name AS PartitionFunctionName,
    ds.destination_id AS PartitionNumber,
    fg.name AS FilegroupName
FROM sys.partition_schemes ps
JOIN sys.partition_functions pf ON ps.function_id = pf.function_id
JOIN sys.destination_data_spaces ds ON ps.data_space_id = ds.partition_scheme_id
JOIN sys.filegroups fg ON ds.data_space_id = fg.data_space_id;

-- Create Partitioned Table
CREATE TABLE Sales.Orders_Partitioned
(
	OrderID INT,
	OrderDate DATE,
	Sales INT
) ON SchemePartitionByYear (OrderDate)

-- Insert Data Into the Partitioned Table
INSERT INTO Sales.Orders_Partitioned VALUES (1, '2023-05-15', 100);
INSERT INTO Sales.Orders_Partitioned VALUES (2, '2024-07-20', 50);
INSERT INTO Sales.Orders_Partitioned VALUES (1, '2025-06-15', 10);
INSERT INTO Sales.Orders_Partitioned VALUES (1, '2026-07-22', 30);


SELECT * FROM Sales.Orders_Partitioned

-- Query List
SELECT
    p.partition_number AS PartitionNumber,
    f.name AS PartitionFilegroup,
    p.rows AS NumberOfRows
FROM sys.partitions p
JOIN sys.destination_data_spaces dds ON p.partition_number = dds.destination_id
JOIN sys.filegroups f ON dds.data_space_id = f.data_space_id
WHERE OBJECT_NAME(p.object_id) = 'Orders_Partitioned';


