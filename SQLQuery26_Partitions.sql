

																									       --PARTITIONS


--1. Divides big table into smaller partitions while still being treated as a single logical table

--------------------------------------------------------------------------------------------------------------------------------------------



																									   --BUILDING PARTITIONS
																							--#1. CREATE PARTITON FUNCTION


--1. PARTITON FUNCTION
		--1. Deifine the logic on how to divide your data into partitions, Based on partiton key like (Column, Region...)

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


--STEP: 1 CREATE A PARITION FUNCTION

Create partition function PartitionByYear (Date)
as range left for values ('2023-12-31', '2024-12-31', '2025-12-31')



--CREATE LIST OF ALL EXISTING PARTITION FUNCTION

--select * from sys.Partition_Functions


--select
--	name,
--	function_id,
--	type,
--	type_desc,
--	boundary_value_on_right
--from sys.Partition_functions


------------------------------------------------------------------------------------------------------------------------------------------



																										--BUILDING PARTITIONS
																									--#2 CREATE FILEGROUPS


--1. Logical container of one or more data files to help organize partitions


--STEP 2 : CREATE	FILEGROUPS

use SalesDB;

--alter database SalesDB add filegroup FG_2023;
--alter database SalesDB add filegroup FG_2024;
--alter database SalesDB add filegroup FG_2025;
--alter database SalesDB add filegroup FG_2026;


--2. IF YOU HAVE MISTAKEN THE NAME THEN YOU CAN CHANGE IT

--alter database SalesDB remove filegroup FG_2023;
--alter database SalesDB add filegroup FG_2023;


--3. QUERY LISTS ALL EXISITING FILEGROUPS
	--PRIMARY ---> DEFAULT FILEGROUP WHERE ALL OBJECTS OF DATABASE IS STORED

--select * 
--from sys.filegroups
--where type = 'FG'

--------------------------------------------------------------------------------------------------------------------------------------------


																											 --BUILDING PARTITIONS
																										 --#3. CREATE DATA FILES


--1. STEP: 3 ------> ADD  " .ndf "  FILES TO EACH FILEGROUP


--Alter database SalesDB Add file
--(
--	Name = P_2023, --lOGICAL NAME
--	Filename = 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\P_2023.ndf'
--) to filegroup FG_2023


--alter database SalesDB add file
--(
--	Name = P_2024,
--	filename = 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\P_2024.ndf'
--) to filegroup FG_2024


--alter database SalesDB add file
--(
--	Name = P_2025,
--	filename = 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\P_2025.ndf'
--) to filegroup FG_2025


--alter database SalesDB add file
--(
--	Name = P_2026,
--	filename = 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\P_2026.ndf'
--) to filegroup FG_2026



--2. LISTING THE DATA FILES

--SELECT 
--    name AS logical_name,
--    physical_name,
--    type_desc,
--    state_desc
--FROM sys.database_files;



--3. SELECTING ALL THE DATAFILES CREATED 

--select
--*
--from sys.master_files



--4. SELECTING THE LOGICAL AND PHYSICAL NAMES AND OTHERS ETC.

--select
--	fg.name as filegroupName,
--	mf.name AS LogicalFileName,
--	mf. physical_name AS PhysicalFilePath,
--	mf.size / 128 AS SizeInMB
--from 
--	sys.filegroups fg
--JOIN
--	sys.master_files mf ON fg.data_space_id = mf.data_space_id
--where 
--	mf.database_id  = DB_ID('SalesDB')


-------------------------------------------------------------------------------------------------------------------------------------------



																										 --BUILDING PARITIONS
																							--#4. CREATE PARTITION SCHEMA


--STEP : 4 ------> CREATING PARTITONS SCHEMS
--NOTE : 1 ------> SORT THE FILEGROUPS ACCORDING TO THE RESULT OF THE FUNCTIONS PARITIONS
--NOTE : 2 ------> 3 BOUNDARIES = 4 PARTIONS = 4 FILEGROUPS


--create partition scheme SchemePartitionByYear
--as Partition PartitionByYear
--to (FG_2023, FG_2024, FG_2025, FG_2026)


--QUERY LISTS ALL PARTITION SCHEME

--SELECT 
--    ps.name AS PartitionSchemeName,
--    pf.name AS PartitionFunctionName,
--    ds.destination_id AS PartitionNumber,
--    fg.name AS FilegroupName
--FROM sys.partition_schemes ps
--JOIN sys.partition_functions pf ON ps.function_id = pf.function_id
--JOIN sys.destination_data_spaces ds ON ps.data_space_id = ds.partition_scheme_id
--JOIN sys.filegroups fg ON ds.data_space_id = fg.data_space_id


--------------------------------------------------------------------------------------------------------------------------------------------



																												--BUlLDING PARTITION
																									--#5 CREATE PARTITION TABLE


--STEP: 5 ----> CREATE THE PARTITIONED TABLE

--Create table Sales.Orders_Partitioned
--(
--	OrderID Int,
--	OrderDate date,
--	Sales int
--) on SchemePartitionByYear (OrderDate)     --give schema name here


--STEP : 6 ----> INSERT DATA INTO THE PARTITIONED TABLE

--insert into Sales.Orders_Partitioned values (1, '2023-05-15', 100)
--insert into sales.orders_partitioned values (2, '2024-07-20', 50);
--insert into sales.orders_partitioned values (3, '2025-12-31', 20);
--insert into sales.orders_partitioned values (4, '2026-01-01', 100);

--select * from Sales.Orders_Partitioned


-- QUERY LISTS ALL PARTITION SCHEME

--SELECT 
--    ps.name AS PartitionSchemeName,
--    pf.name AS PartitionFunctionName,
--    ds.destination_id AS PartitionNumber,
--    fg.name AS FilegroupName
--FROM sys.partition_schemes ps
--JOIN sys.partition_functions pf ON ps.function_id = pf.function_id
--JOIN sys.destination_data_spaces ds ON ps.data_space_id = ds.partition_scheme_id
--JOIN sys.filegroups fg ON ds.data_space_id = fg.data_space_id


--------------------------------------------------------------------------------------------------------------------------------------------



																									    --SQL PARTITIONING
																									--EVERYTHING IS CONNECTED


--------------------------------------------------------------------------------------------------------------------------------------------


																										--PARTITIONED TABLE
																										 --THE PERFORMANCE


select
*
into Sales.Orders_NoPartitioned
from Sales.Orders_Partitioned


select
*
from Sales.Orders_NoPartitioned
where OrderDate = '2026-01-01'


select
*
from Sales.Orders_Partitioned
where OrderDate in ( '2026-01-01', '2025-12-31') 

