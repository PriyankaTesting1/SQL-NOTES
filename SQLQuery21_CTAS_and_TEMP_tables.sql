

																							--CTAS TABLE AND TEMP TABLES


																							    --DB TABLE


--1. A table is structured collection of data similar to spreadsheet or grid (Excel)
			--1. Each row is record
			--2. Intersection between rows and columns is cell, that is a single piece of data
			--3. Whole table gets stored in database as database files, these files gets stored physically in the disk storage of the database

--------------------------------------------------------------------------------------------------------------------------------------------


																										--TABLE TYPES

/*
																											TYPES
																											  |
										----------------------------------------------------------------------------------
										|																																					|
							PERMANANT	TABLE																									TEMPORARY TABLE
										|
					------------------------------------------
					|                                        |
		CREATE / INSERT												CTAS

*/
-------------------------------------------------------------------------------------------------------------------------------------------

																										
																										--TABLE TYPES
																								--1. CREATE / INSERT


--1. CREATE | DEFINE the structure of table
--2. INSERT | INSERT data into the table

--3. Create table create an empty table (structure of the table) then using insert command we can fill the table with the data that can			  come from multiple sources.

--4. After that data is persisted permanantly in the database.
---------------------------------------------------------------------------------------------------------------------------------------------


																											--2. CTAS
																							--CREATE TABLE AS SELECT


--1. Create a new table based on th e result of a SQL query.

--------------------------------------------------------------------------------------------------------------------------------------------


																									--CTAS VS VIEWS


--1. Querying Views is slower than querying CTAS Tables

--------------------------------------------------------------------------------------------------------------------------------------------

																									
																									--CTAS SYNTAX
																						--CREATE / INSERT SYNTAX

/*

1. CREATE SYNTAX::::
										
			CREATE TABLE Table-name
			(
				ID int,                      ------------> DDL STATEMENT
				NAME varchar(50)
			)


2. INSERT SYNTAX:::

			INSERT INTO Table-name
			VALUES (1, 'Frank')
*/

--------------------------------------------------------------------------------------------------------------------------------------------

																								
																									 --CTAS SYNTAX

--1. SYNTAX::  MYSQL | POSTGRES | ORACLE
			
--			CREATE TABLE	NAME AS          ---------------> DDL STATEMENT
--				(
--					select...
--					from...                          ----------------> QUERY
--					where...
--				)


--2. SYNTAX::  SQL SERVER

--			SELECT ...
--			INTO NEW-TABLE
--			FROM ...
--			WHERE ...	

------------------------------------------------------------------------------------------------------------------------------------------



																									    --1. USE CASE (CTAS)
																									--OPTIMIZE PERFORMANCE


--1. CTAS: Jab aap CTAS use karte hain, query ke results precomputed hote hain aur ek permanent table mein store hote hain. Isse next						time query run karne par result jaldi milta hai, kyunki data already stored hota hai.

--1. VIEWS: Views har baar query ko dynamically execute karte hain, jo performance ko slow kar sakta hai, especially agar underlying data							 complex ho ya large ho.
							

--2. CTAS: CTAS ek naya physical table create karta hai, jisme query result ka data store hota hai.

--2. VIEWS: Views sirf ek logical layer hote hain, jo query ko dynamically run karte hain jab bhi unko access kiya jaata hai. Data physical							table mein store nahi hota.

-------------------------------------------------------------------------------------------------------------------------------------------



																									--CREATING TABLE USING 
																													--CTAS


use SalesDB;

--select
--datename(month, OrderDate) OrderMonth,
--count(OrderID) TotalOrders
--INTO	Sales.MonthlyOrders
--from Sales.Orders
--group by datename(month, OrderDate)


--SELECT * from Sales.MonthlyOrders


--DROP table Sales.MonthlyOrders

-------------------------------------------------------------------------------------------------------------------------------------------


																									--HOW tO REFRESH
																												--CTAS


--1. If you execute this once then the MonthlyOrders table will be created but if you try to execute or update again then we will get an			 error

--2. Datebase say that it has already existing table and we can't recreate it, then how come we will be able to refresh or update the					content of the table?

--3. WAYS :
		--1. Drop the table first and create it again
		--2. Using the T-SQL
	

																									--WAY - 1

--select
--Datename(Month, OrderDate) OrderMonth,
--Count(OrderID) TotalOrders
--into Sales.MonthlyOrders
--from Sales.Orders
--group by Datename(Month, OrderDate)

--drop table Sales.MonthlyOrders


																									--WAY - 2


--IF OBJECT_ID('Sales.MonthlyOrders', 'U') is not null          ---> U means user defined table
--		DROP table Sales.MonthlyOrders
--GO
--	 select 
--	 datename(month, OrderDate) OrderMonth,
--	 count(OrderID) TotalOrders
--	 --sum(Sales) TotalSales
--	 into Sales.MonthlyOrders
--	 from Sales.Orders
--	 group by datename(month, OrderDate)

---------------------------------------------------------------------------------------------------------------------------------------------


																								  --2. USE CASE
																							--CREATING A SNAPSHOT


--1. CTAS is used in order to create a persistant snapshot of data at specific time in order to analyze data quality issue

--2. Snapshot ka concept uss situation mein use hota hai jab aapko ek specific point of time pe data ka ek static copy chahiye hoti hai, jo			baad mein kisi bhi time use kiya jaa sake. CTAS (Create Table As Select) ka use snapshot create karne ke liye bahut effective hai.

--3. Jab aap CTAS use karte hain, toh aap ek query likhte hain jo specific data ko select karti hai aur phir us data ko ek nayi table mein				store kar deti hai. Yeh ek snapshot create karne ka simplest aur fastest method hai, kyonki CTAS ek physical table create karta hai					jisme query ke results ka static copy store hota hai.

--4. WHEN TO USE -->
		--1. Historical Analysis: Jab aapko data ka ek snapshot chahiye hota hai, jise aap future mein refer kar sakein,
		--2. Agar aapko ek aisa dataset chahiye, jisme data ek fixed time ke liye consistent ho, toh CTAS snapshot helpful ho sakta hai.
		--3. Aap ek snapshot create kar sakte hain jisme kisi important data ko backup ke roop mein store kiya jaata hai,

-------------------------------------------------------------------------------------------------------------------------------------------


																					         --3. USE CASE
																					 --PHYSICAL DATA MARTS IN DWH


--1. In the context of a Data Warehouse (DWH), a Data Mart is a subset of the data warehouse that is focused on a specific business				 function or department. For example, a sales data mart, finance data mart, or marketing data mart. CTAS (Create Table As Select) is a   common approach used to create physical data marts within a DWH.

--2. Data marts help reduce complexity, improve performance, and provide faster access to the data relevant to that business unit.

--3. Data marts help reduce complexity, improve performance, and provide faster access to the data relevant to that business unit.

--4.	 A Physical Data Mart is a materialized table that contains data from various sources (such as operational databases or other data				  marts) that have been transformed and organized to serve specific business needs.

--5. Unlike views or virtual tables, a physical data mart stores data in a physical table, meaning the data is actually stored on disk and can			be indexed, partitioned, and optimized for performance.

--6. CTAS is ideal for creating physical data marts because it allows you to select data from different sources (often from the main data				warehouse) and materialize it into a new physical table (the data mart). The data is stored separately from the source data, providing			optimized access for users who need it.

--7. Using CTAS to create data marts allows you to preprocess, aggregate, or filter the data, improving performance for analytical queries.



																							--PHYSICAL DATA MARTS:

--Persisted the data marts of DWH improves the speed of data retrieval compared to using views

-------------------------------------------------------------------------------------------------------------------------------------------


																											--TABLE TYPES
																								--2. TEMPORARY TABLES


																					--WHAT ARE TEMPORARY TABLES?
																						

--1. Stores intermeditate results in temporary storage within the database during the session.
--2. The database will drop all the temporary tables once the session ends.



																--DIFFERENCE BETWEEN CTAS AND TEMPORARY TABLES

--1. SCOPE :
		--1. CTAS ---->		The table created via CTAS is a permanent table in the database. Once the table is created, it behaves like any other								table in the	database, which means it exists across sessions and can be queried and modified later.

		--2. TEMP TABLES ----> A temporary table is a special type of table that is used to store intermediate results during a session or														transaction. Temporary tables are automatically dropped at the end of the session (or transaction) or when													explicitly dropped by the user.



																									--WHAT IS SESSION?

--1. The time between connecting to and disconnecting from the database. 

--2. Once we close the client you get disconnected from the database and maybe shut down your pc, In this situtation database going to go		and destroy and delete all the temporary tables that you have created during the session. So that means the table going to live as long		as you have a session

--------------------------------------------------------------------------------------------------------------------------------------------


																									--TEMPORARY TABLES
																									--SYNTAX & EXAMPLES


--SYNTAX::

					--SELECT ....
					--INTO #NEW-TABLE					--------> # is necessary to create temp table
					--FROM ...
					--WHERE ....

---------------------------------------------------------------------------------------------------------------------------------------------


																						--TEMPORARY TABLE 


--1.CREATING TEMP TABLE

--select
--*
--INTO #Orders
--from Sales.Orders


--2. SELECTING DATA FROM TEMP TABLES

--select 
--* 
--from #Orders


--3. DELETING PARTICULAR ROWS 

--delete from #Orders
--where OrderStatus = 'Delivered'

--select * from #Orders


--4. LOADING TEMP TABLE INTERMEDIATE RESULT INTO PERMANENT TABLE

--select
--*
--INTO Sales.OrdersTest
--from #Orders

--select * from Sales.OrdersTest

--------------------------------------------------------------------------------------------------------------------------------------------


																									--HOW DATABASE
																							--EXECUTE TEMP TABLES

/*
Got it! Here's a simple workflow for how temporary tables work behind the scenes:

1. **User Request**: A query is executed that requires a temporary table (e.g., complex joins or aggregations).
2. **Create Temp Table**:

   * If explicit, the DB creates a temporary table (`CREATE TEMPORARY TABLE`).
   * If implicit, the DB creates a temp table automatically for intermediate results.
3. **Store Data**: The database decides whether to store the temp table in memory or on disk based on data size.
4. **Operations on Temp Table**: The query performs operations like `INSERT`, `SELECT`, or `UPDATE` on the temporary table.
5. **Indexes (Optional)**: The DB may create temporary indexes on the table to speed up the query.
6. **Process Query**: The database executes the query using the temp table (e.g., sorting, filtering).
7. **Session Ends**: When the session or transaction ends, the temp table is automatically dropped.
8. **Cleanup**: The database clears the temp table from memory or disk, freeing up resources.

This is the basic flow for temp tables in most databases.
*/

--------------------------------------------------------------------------------------------------------------------------------------------


																								--1. TEMP USE CASE
																							--INTERMEDIATE RESULT


--------------------------------------------------------------------------------------------------------------------------------------------


																										
																										 --SQL TABLES 
																											--SUMMARY

/*
1. Structured collection of data like spreadsheet (Columns & rows)

2. TYPES:
		1. Permanant Table: data live forever in the database
						|------- 1. Create-insert
					 |--------2. CTAS (create table from a query
		2. Temporary Table: Data live only during the session


2. CTAS USE CASES:
		1. Optimize performance : persists complex sql logic in table
		2. Creating snapshot : To analyze bugs and data issues


3. ADVANTAGE OF TEMP TABLES:
		1. Automatic cleanup after session ends
*/

--------------------------------------------------------------------------------------------------------------------------------------------


																								
																									--COMPARISON
																	--SUBQUERY VS CTE VS VIEW VS CTAS VS TEMP


/*
CHALLENGES:
	1. Redundancy
	2. Performance issues
	3. Complexity
	4. Hard to maintain
	5. DB Stress
	6. Security


SOLUTIONS:
	1. Subquery
	2. CTE (Common table expression)
	3. Views
	4. Temp Tables
	5. CTAS (Create table as select)

*/
	