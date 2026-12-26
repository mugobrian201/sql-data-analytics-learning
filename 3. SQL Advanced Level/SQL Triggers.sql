-- SQL Triggers
-- Special SPs (set of statements) that automatically runs in response to a special event on a table or view

-- Trigger tpyes;
	-- 1. DML Triggers (INSERT, UPDATE, DELETE). Has two types;
		-- 'AFTER' (runs after the event) and 'INSTEAD OF' (runs during the event) Triggers
	-- 2. DDL Triggers (CREATE, ALTER, DROP)
	-- 3. LOGIN Triggers 

-- USE CASE ; Logs

-- Step 1 : Create log table
CREATE TABLE Sales.EmployeesLogs (
	LogID INT IDENTITY(1,1) PRIMARY KEY,
	EmployeeID INT,
	LogMessage VARCHAR(255),
	LogDate DATE
)

-- Step 2 : Create Trigger on Employees Table
CREATE TRIGGER trg_AfterInsertEmployee ON Sales.Employees
AFTER INSERT 
AS
BEGIN
	INSERT INTO Sales.EmployeesLogs (EmployeeID, LogMessage, LogDate)
	SELECT
		EmployeeID,
		'New Employee Added =' + CAST(EmployeeID AS VARCHAR),
		GETDATE()
	FROM INSERTED -- A virtual table that holds a copy of the rows that are being inserted into the target table (only available during the execution of this trigger)
END

-- Step 3 : Insert New Data into Employees
SELECT * FROM Sales.EmployeesLogs

INSERT INTO Sales.Employees
VALUES
(6, 'Aisha', 'Jumwa', 'HR', '2002-07-22', 'F', 67000, 3)


