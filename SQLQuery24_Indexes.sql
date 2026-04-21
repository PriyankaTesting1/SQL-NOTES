		


																					--PERFORMANCE OPTIMIZATION
																									  --INDEXES


--1. INDEX ---> Data structure provides quick access to data optimizing the speed of the queries.

--2. Understand it like a book index, finding a topic by searching page by page is so stressful so we would use index of the book to find the			particular topic easisly in seconds.

--------------------------------------------------------------------------------------------------------------------------------------------


																										--INDEX TYPES

/*
																											INDEXES
																													|
									------------------------------------------------------------------------------------
									|                                         |                                         |
						STRUCTURE                                STORAGE                               FUNCTION
						 1. CLUSTER INDEX                  1. ROWSTORE INDEX                      1. UNIQUE INDEX
						 2. NON-CLUSTER INDEX            2. COLUMNSTORE INDEX                 2. FILTER INDEX

*/

--TRADE-OFF :-----> Some Indexes are better for reading, others for writing performance

---------------------------------------------------------------------------------------------------------------------------------------------
																											

																										--HEAP STRUCTURE


--1. When we create a database, for eg: customer table having 2 columns ID, Name, At client side we will see it like a spreadsheet consists			of rows and columns, but behind the scenes database store it differently.


--2. Database store it differently. Its going to store data in a datafile on a disk and inside this file data can be stored inside blocks called				pages .


--3. PAGE ----> The smallest unit of data storage in a database (8kb), Its a fixed size. It stores anything (Data, Metadata, Indexes. etc)
				--TYPES OF PAGES
						--1. Data page
						--2. Index Page


--4. HOW DATA PAGE LOOKS LIKE: ( IT IS DIVIDES INTO MULTIPLE SECTIONS)
		--1. First, Page Header (stores metadata like pageID and a unique number for each page)

		--2. Second, Variable Size (Where row data going to be stored, and sql try to fit as many rows it can in a single page).

		--3. Third, Offset Array (This is a quick index for the rows stored inside the page , It keep tracks where row begins so that sql can	 eaisly locate a specific row wihout having sql scanning the whole page in order to finding a row.


--5. HEAP ----> A table without clusted index , rows are stored without any particular order, very quick to insert data, finding something									from this table can be really hectic SO. FAST WRITES, SLOW READ	.
									--1. Sql will search each page to find the data, it will can each row, this process we call it FULL DATA SCAN
									

--6. TABLE FULL SCAN -------> Scans the entire table page by page and row by row, searching for data


--7. If you have big table where 1000s or millions of rows exists, searching through the heap structure can be very painful and slow in one			 order to locate a row. Thats why we need indexes in databases.
                           


----------------------------------------------------------------------------------------------------------------------------------------------


																											--INDEXES
																									--1. STRUCTURE
																							 --1. CLUSTER INDEXES


--1. Here data gets sorted according to the lowest to the highest value of ID, after doing that sql will go start structuring and building the		 B-tree.

--2. B-TREE (BALANCE TREE) -------> Hieracheal structure storing data at leaves to help quickly locate data

--3. Because of B-tree its going to be very easy to find the specific information.

/*
																										
																											 ROOT NODE
																														|
																			-----------------------------------------------
																			|																					|
																	Intermediate														Intermediate
																			|																					|
														----------------------                        ------------------------
														|										|                       |                      |
												Leaf Node         Leaf Node              Leaf Node            Leaf Node

*/

--4. Different levels 
		--1. LEAF LEVEL : sorted data paged and the data stored at the leaf level
		--2. INTERMEDIATE LEVEL : SQL uses different types of pages here (Index page ---> It stores key values (pointer) to another page.															It does not store the actual rows.
		--3. ROOT NODE : Root node is pointing to another index page not directly to the data page 


---------------------------------------------------------------------------------------------------------------------------------------------



																									--NON-CLUSTERED INDEX


--1. AT HEAP STRUCTURE WHERE OUR TABLE DON'T HAVE ANY INDEX AND DATA IS STORED RANDOMLY INSIDE THE PAGES.

--2. IF WE CREATE NON-CLUSTERED INDEX ON CUSTOMERID WHAT CAN HAPPEN?

		--1. A NON-CLUSTERED INDEX won't recognize or change anything on data pages

		--2. SQL will start to build the B-STRUCTURE, immediately building the index page	, earlier it is used to the pointers to the						  datapages ,but this time it is going to store the key ---> customerID, and it points to the address where exactly the row is					stored.


		--3.  1  ---------------> 1   :   102   :   96
		  --(CustomerID)    (FileID)  (Pg.no.)  (Row Offset)
			--|                                               |
			--_________________________________________________
									--RID (Row ID)


		--4. Index pages that have row identifier	can be stored at leaf nodes.


--------------------------------------------------------------------------------------------------------------------------------------------



																				--CLUSTERED INDEX VS NON-CLUSTERED INDEX


--1. DEFINATION
		--1. CLUSTERED INDEX  -----> Physically stored and stores data.
		--1. NON-CLUSTERED INDEX ------> Separate structure with pointers to the data.

--2. NUMBER OF INDEXES
		--1. CLUSTERED INDEX -----> One index per table
		--1. NON-CLUSTERED INDEX ----> Multiple indexes are allowed

--3. READ PERFORMANCE
	  --1. CLUSTERED INDEX ---> FASTER
		--1. NON-CLUSTERED INDEX ----> SLOWER

--4. WRITE PERFORMANCE
	  --1. CLUSTERED INDEX ----> Slower, due to potential data reordering
		--1. NON-CLUSTERED INDEX ----> Faster, since physical data order is unaffected.

--5. STORAGE EFFICIENCY
		--1.	CLUSTERED INDEX ----> More storage efficient
		--1. NON-CLUSTERED INDEX ----> Requires additional storage space

--6. USE CASES:
		--1. CLUSTERED INDEX
				--1. Unique column
				--2. Not frequently modified column
				--3. Improve range query performance

		--2. NON-CLUSTERED INDEX
				--1. Columns frequently used in search conditions and joins
				--2. Exact match queries.


----------------------------------------------------------------------------------------------------------------------------------------------



																								--HOW TO CREATE INDEX


--1. SYNTAX -----> 
									--CREATE [CLUSTERED | NONCLUSTERED] INDEX index_name ON Table_name (Column1, column2...)
																								
--2. Default is nonclustered.
--3. Examples : 
				--1. Create Clustered Index IX_Customers_ID On Customers(ID)
				--2. Create Nonclustered Index IX_Customers_ID on Customers(City)
				--3. Create Index IX_Customers_Name On Customers (LastName ASC, FirstName DESC)

--4. A primary key (PK) automatically creates a clustered index by default

---------------------------------------------------------------------------------------------------------------------------------------------


																									
																									   --CREATING INDEX


use SalesDB


--select 
--*
--Into Sales.DBCustomers
--from Sales.Customers


--1. ONLY ONE CLUSTERED INDEX CAN BE CREATED PER TABLE

--Create Clustered index idx_DBCustomers_CustomerID 
--on Sales.DBCustomers (CustomerID)                  


--2. IT WILL GIVE ERROR BECAUSE YOU CANNOT CREATE NEW CLUSTERED INDEX IF ALREADY EXISTS

--Create Clustered index idx_DBCustomers_FirstName
--on Sales.DBCustomers (FirstName)                   


--3. THOUGHT YOU SELECTED WRONG COLUMN AND WANT TO CHANGE IT ---> YOU HAVE DELETE THE INDEX

--drop index idx_DBCustomers_CustomerID	on Sales.DBCustomers
--drop index idx_DBCustomers_FirstName on Sales.DBCustomers


--select 
--*
--from Sales.DBCustomers
--where LastName = 'Brown'

--create nonclustered index idx_DBCustomers_LastName
--on Sales.DBCustomers (LastName) 

--create index idx_DBCustomers_FirstName
--on Sales.DBCustomers (FirstName)


---------------------------------------------------------------------------------------------------------------------------------------------


																										 --COMPOSITE INDEX

																									--LEFTMOST PREFIX RULE


--1. INDEX WORKS ONLY IF YOUR QUERY FILTERS START FROM THE FIRST COLUMN IN THE INDEX AND FOLLOW THE ORDERS. BE   CAREFUL WITH THE ORDER OF THE COLUMNS.


--select
--*
--from Sales.DBCustomers
--where Country = 'USA' and Score > 500 


--select
--*
--from Sales.DBCustomers
--where Country = 'USA'    -----> using prefix rule


--select 
--*
--from Sales.DBCustomers
--where Score >500

--create index idx_DBCustomers_CountryScore
--on Sales.DBCustomers (Country, Score)


---------------------------------------------------------------------------------------------------------------------------------------------


																											--INDEX ORDER



--A,B,C,D

----INDEX WILL BE USED'

--A
--A,B
--A,B,C

----INDEX WON'T BE USED

--B
--A,C
--A,B,D

---------------------------------------------------------------------------------------------------------------------------------------------


																												   --WHAT IS 
																									  --COLUMNSTORE INDEX


---------------------------------------------------------------------------------------------------------------------------------------------



																								--HOW SQL BUILDS COLUMNSTORE
																												--THE PROCESS


---------------------------------------------------------------------------------------------------------------------------------------------



																										  --ROWSTORE INDEX
																														 --VS
																										--COLUMN STORE INDEX

/*
1. DEFINATION 
		1. Rowstore ----> Organizes and stores data row by row
		2. Columnstore ----> Organizes data and stores column by column


2. STORAGE EFFICIENCY
		1. Rowstore ----> Less efficient in storage
		2. Columnstore ----> Highly efficient with compression


3. READ AND WRITE OPTIMIZATION
		1. Rowstore ----> Fair speed for read and write operations
		2. Columnstore ----> Fast read performance , slow write performance


4. I/O EFFICIENCY
		1. Rowstore ----> Lower (Retrieve all columns) 
		2. Columnstore ----> Higher (Retireve specific columns)


5. BEST FOR 
		1. Rowstore ----> OLTP (Transactional) commerce, banking, Financial system, order processing
		2. Columnstore ----> OLAP (Analytical) Data warehouse, Business Intelligence, Reporting, Analysis

*/

--------------------------------------------------------------------------------------------------------------------------------------------



																										    --HOW TO STORE 
																										--COLUMNSTORE INDEX\



--1. SYNTAX ---->
--									CREATE  [CLUSTERED | NONCLUSTERED] [COLUMNSTORE] INDEX index_name
--									ON table_name (Col1, Col2,....)


--2. Default is rowstore index (when we don't specify anything then its rowstore)


--3. ROWSTORE -------->:
		--1. Create Nonclustered Index IX_Customers_Country on Customers(Country)
		--2. Create Clustered Index IX_Customers_ID on Customers(ID)


--4. COLUMNSTORE -------->:
		--1. Create NonClustered Columnstore Index IX_Customers_Country On Customers (Country)
		--2. Create Clustered Columnstore Index IX_Customers_Country on Customers


--5. RULE :
		--1. You can't specify columns in clustered index columnstore
    --2. You cannot create multiple columnstore indexes for each table.


--use SalesDB
																												 
--Create Clustered Columnstore index idx_DBCustomers_CS 
--on Sales.DBCustomers

--drop Index idx_DBCustomers_CS on Sales.DBCustomers

--create nonclustered columnstore index idx_DBCustomers_CS_FirstName
--on Sales.DBCustomers (FirstName)

---------------------------------------------------------------------------------------------------------------------------------------------



																									   --USING DATABASE 
																									--AdventureWorksDW2022


--1. To see the Heap, RowStore stucture and ColumnStore Structure

---------------------------------------------------------------------------------------------------------------------------------------------



																					--COMPARING HEAP, ROWSTORE, COLUMNSTORE



--Use AdventureWorksDW2022;


--1. HEAP STRUCTURE

--select 
--*
--Into FactInternetSales_HP
--from dbo.FactInternetSales



--2. ROWSTORE STRUCTURE

--select
--*
--Into FactInternetSales_RS
--from dbo.FactInternetSales

--create clustered index idx_FactInternetSales_RS_PK
--on FactInternetSales_RS (SalesOrderNumber, SalesOrderLineNumber)



--3. COLUMNSTORE STRUCTURE		

--select
--*
--into FactInternetSales_CS
--from dbo.FactInternetSales

--create clustered columnstore index idx_FactInternetSales_CS_PK
--on FactInternetSales_CS


--NOTE  -------> Storage Efficiency
		--	1.	Columnstore Index
		--	2. Heap Table
		--3. Rowstore clustered Index


--------------------------------------------------------------------------------------------------------------------------------------------



																									     --UNIQUE INDEX


--1. DEFINATION  ------->  it is a type of index that ensures no duplicate values exist in the specific column

--2. BENIFITS : 
		--1. Enforces Uniqueness
		--2. Slightly increase query performance

--3. PERFORMANCE --------> Writing to an unique index is slower than non-unique, Reading in unique is faster than the non-unique

--4. SYNTAX : ------> No duplicates are allowed
											--1.
											--CREATE  [UNIQUE] [CLUSTERED | NONCLUSTERED] [COLUMNSTORE] INDEX index_name
											--ON table_name (Column1, column2...)
		  

											--2.
											--CREATE INDEX IX_Customers_Email on Customers (Email)            ----> duplicates are allowed
											
											--CREATE INDEX IX_Customers_Email ON Customers (Email)           ----> Duplicates are not allowed
		

---------------------------------------------------------------------------------------------------------------------------------------------


																										
																											 --UNIQUE INDEX 
																											--UNDERSTANDING



--use SalesDB

--select 
--* 
--from Sales.Products


                        --1. DUPLICATES IN THE COLUMNS WILL PREVENT CREATING A UNIQUE INDEX.


--create unique nonclustered index idx_Products_Category   --category has duplicates so error
--on Sales.Products (Category)


                        --2. TRYING TO INSERT DUPLICATE VALUE, IT WILL GIVE ERROR AGAIN


--Create unique nonclustered index idx_Products_Products
--on Sales.Products(Product)

--Insert into Sales.Products (ProductID, Product) values (106, 'Caps')


--------------------------------------------------------------------------------------------------------------------------------------------



																							    --FILTERED INDEX



--1. FILTERED INDEX ------> AN INDEX THAT INCLUDES ONLY ROWS MEETING THE SPECIFIED CONDITIONS

--2. BENIFITS
		--1. Targeted Optimization
		--2. Reduce storage : Less data in the index

--3. SYNTAX:
							--CREATE [UNIQUE] [NONCLUSTERED] INDEX index_name 
							--ON table_name (column1, column2, ...)
						 -- WHERE [Condition]

--4. RULES :
		--1. You cannot create a filtered index on a clustered index 
		--2. You cannot create a filtered index on a columnstore index.

--use SalesDB

--select * from Sales.Customers
--where Country = 'Germany'

--create nonclustered index idx_Customers_Country 
--on Sales.Customers (Country)
--where Country = 'USA'


--------------------------------------------------------------------------------------------------------------------------------------------



																											--CHOOSE THE RIGHT INDEX


--WHEN TO USE

--1. HEAP ----> fast inserts ( For staging tables)
--2. Clustered Index -----> For primary keys. If not, then for date columns (OLTP)
--3. Columnstore Index -----> For analytical queries, reduce size of large tables. (OLAP)
--4. Non Clustered Index -----> For non-PK columns (foreign keys, joins, filter)
--5. Filtered Index -----> Target subset of data reduce the size of the index
--6. Unique Index -----> Enforce Uniqueness improves query speed

--------------------------------------------------------------------------------------------------------------------------------------------



																											    --INDEX 
																							--MANAGEMENT & MONITORING

--INDEX MANAGEMENT
--1. monitor index usage


																				--LIST ALL THE INDEXES ON A SPECIFIC TABLE


--sp_helpindex  ---> It is a stored procedure comes with the database
--Sys ----> Contains metadata about database tables, views, indexes.. etc.



---																								-1. MONITOR INDEX USAGE



--sp_helpindex 'Sales.DBCustomers'

--select * from sys.indexes


--select
--Object_id,
--name as IndexName,
--type_desc as IndexType,
--is_primary_key as IsPrimaryKey,
--is_unique as IsUnique,
--is_disabled as IsDisabled
--from sys.indexes


--select
--*
--from sys.tables


--select
--	tbl.name as TableName,
--	idx.Object_id,
--	idx.name as IndexName,
--	idx.type_desc as IndexType,
--	idx.is_primary_key as IsPrimaryKey,
--	idx.is_unique as IsUnique,
--	idx.is_disabled as IsDisabled
--from sys.indexes idx
--join sys.tables tbl
--on idx.object_id = tbl.object_id
--order by tbl.name, idx.name


--ANOTHER INDEX ---> DMV (DYNAMIC MANAGEMENT VIEW)
		--	1. PROVIDES REAL-TIME INSIGHTS INTO DATABASE PERFORMANCE AND SYSTEM HEALTH

--select * from sys.dm_db_index_usage_stats


--select
--	tbl.name as TableName,
--	idx.Object_id,
--	idx.name as IndexName,
--	idx.type_desc as IndexType,
--	idx.is_primary_key as IsPrimaryKey,
--	idx.is_unique as IsUnique,
--	idx.is_disabled as IsDisabled,
--	s.user_seeks as UserSeek,
--	s.user_scans as UserScan,
--	s.user_lookups as UserLookUps,
--	s.user_updates as UserUpdates,
--	coalesce(s.last_user_seek, s.last_user_scan) LastUpdate
--from sys.indexes idx
--join sys.tables tbl
--on idx.object_id = tbl.object_id
--left join sys.dm_db_index_usage_stats s
--on idx.object_id = s.object_id 
--and s.index_id = idx.index_id
--order by tbl.name, idx.name


--2. INDEXES WHICH ARE NOT USED SHOULD BE DROPPED AFTER PROPER RESEARCH AND CONSULTS WITH COLLEGUES

--3. IT HELPS :
			--1. IMPROVED WRITE PERFORMANCE


---------------------------------------------------------------------------------------------------------------------------------------------



																							--INDEX MANAGEMENT & MONITORING
																									--MONITOR MISSING INDEXES



--use AdventureWorksDW2022


--select
--		fs.SalesOrderNumber,
--		dp.EnglishProductName,
--		dp.color
--from FactInternetSales fs
--Inner join DimProduct dp
--on fs.ProductKey = dp.ProductKey
--where dp.color = 'Black'
--AND fs.OrderDateKey Between 20101229 and 20101231


--select * from sys.dm_db_missing_index_details
       

--------------------------------------------------------------------------------------------------------------------------------------------


																						--MONITOR DUPLICATE	INDEXES

--select * from sys.indexes
--select * from sys.tables
--select * from sys.index_columns
--select * from sys.columns


--SELECT  
--	tbl.name AS TableName,
--	col.name AS IndexColumn,
--	idx.name AS IndexName,
--	idx.type_desc AS IndexType,
--	Count(*) over(partition by tbl.name, col.name) ColumnCount
--FROM sys.indexes idx
--JOIN sys.tables tbl ON idx.object_id = tbl.object_id
--JOIN sys.index_columns ic ON idx.object_id = ic.object_id AND idx.index_id = ic.index_id
--JOIN sys.columns col ON ic.object_id = col.object_id AND ic.column_id = col.column_id
--ORDER BY ColumnCount desc


---------------------------------------------------------------------------------------------------------------------------------------------



																								--INDEX MANAGEMENT  & MONITORING
																								       --UPDATES STATSTICS


/* ======================================
   Update Statistics
========================================*/

--SELECT 
--    SCHEMA_NAME(t.schema_id) AS SchemaName,
--    t.name AS TableName,
--    s.name AS StatisticName,
--    sp.last_updated AS LastUpdate,
--    DATEDIFF(day, sp.last_updated, GETDATE()) AS LastUpdateDay,
--    sp.rows AS 'Rows',
--    sp.modification_counter AS ModificationsSinceLastUpdate
--FROM sys.stats AS s
--JOIN sys.tables AS t
--    ON s.object_id = t.object_id
--CROSS APPLY sys.dm_db_stats_properties(s.object_id, s.stats_id) AS sp
--ORDER BY sp.modification_counter DESC;

---- Update statistics for a specific automatically created system statistic
--UPDATE STATISTICS Sales.DBCustomers _WA_Sys_00000003_73852659;
--GO

---- Update all statistics for the Sales.DBCustomers table
--UPDATE STATISTICS Sales.DBCustomers;
--GO

---- Update statistics for all tables in the database
--EXEC sp_updatestats;
--GO

--------------------------------------------------------------------------------------------------------------------------------------------


																									 --UPDATING STATSTICS


--1. Weekly job to update statstics on weekends
--2. After migrating data

---------------------------------------------------------------------------------------------------------------------------------------------


																							--INDEX MANAGEMENT & MONITORING
																									--MONITORING FRAGMENTATION


--1. FRAGMENTATION
	--1. Unused spaces in the data page
	--2. Data pages are out of order


--2. FRAGMENTATION METHODS
	--1. REORGANIZE
		--1. Defragments leaf nodes to keep them sorted
		--2. 'Light' Operation

	--2. REBUILD
		--1. Recreate index from scratch
		--2. 'heavy' operation


--3. AVG_FRAGMENTATION_IN_PRESENT  -----> Indicates how out of order pages are within the index. 
																							 --0% means no fragmentation (perfect)
																							 --100% means index is completely fragmented (out of order)

--select
--*
--from sys.dm_db_index_physical_stats (DB_ID(), null, null, null, 'LIMITED')

--------------------------------------------------------------------------------------------------------------------------------------------



																								--WHEN TO DEFRAGMENT?


--<10%  No action needed
--10-30%  Reorganize
-->30%  Rebuild (the whole index)


