/* ====================================================================================
																 SQL DATE & TIME FUNCTIONS
---------------------------------------------------------------------------------------------------------
   This script demonstrates various date and time functions in SQL.
   It covers functions such as GETDATE, DATETRUNC, DATENAME, DATEPART,
   YEAR, MONTH, DAY, EOMONTH, FORMAT, CONVERT, CAST, DATEADD, DATEDIFF,
   and ISDATE.
   
   Table of Contents:
     1. GETDATE | Date Values
     2. Date Part Extractions (DATETRUNC, DATENAME, DATEPART, YEAR, MONTH, DAY)
     3. DATETRUNC
     4. EOMONTH
     5. Date Parts
     6. FORMAT
     7. CONVERT
     8. CAST
     9. DATEADD / DATEDIFF
    10. ISDATE
=======================================================================================
*/																				


------------------------------------------------------------------------------------------------------------
																			--DATE AND TIME FUNCTIONS
																			--DATE ====> YEAR-MONTH-DAY
																			--TIME ====> HOURS-MINUTES-SECONDS
------------------------------------------------------------------------------------------------------------

use SalesDB

--select * from Sales.Orders

--select 
--OrderID,
--OrderDate,
--ShipDate,
--CreationTime
--from Sales.Orders

--==================================================================================================================	
																							--DATE AND TIME VALUES
--==================================================================================================================

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
--1.Date column from table
--2.Hardcoded constant string values
--3.GETDATE() function to get dates
--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

-----------------------------------------
--1. DATE COLUMN FROM TABLE
-----------------------------------------
--select 
--OrderID,
--OrderDate,
--ShipDate,
--CreationTime
--from Sales.Orders

----------------------------------------------------
--2. HARDCODED CONSTANT STRING VALUES
----------------------------------------------------
--select
--OrderID,
--CreationTime,
--'2025-08-20' as Hardcoded_Date
--from Sales.Orders

----------------------------------------------------------------------------------------------------------------------------
--3.GETDATE() RETURNS THE CURRENT DATE AND TIME AT THE MOMENT WHEN THE QUERY IS EXECUTED
----------------------------------------------------------------------------------------------------------------------------
--select 
--OrderID,
--CreationTime,
--'2025-08-20' as hardcoded,
--GETDATE() as today
--from Sales.Orders


--==================================================================================================================
																			--EXTRACTING THE PARTS OF THE DATES
--==================================================================================================================

---------------------------------------------------------------------------------------------------------------------------------------------
--1.WE CAN EXTRACT THE PARTS WHICH WE NEED LIKE DAY, OR MONTH, YEAR
--2.WE CAN CHANGE THE FORMAT OF THE DATE (12/03/25, 12.03.2025, 20 AUG 2023
--3.WE CAN DO THE CALULATIONS ON DATE LIKE ADDITION, SUBTRACTION
--4.WE CAN VALIDATE THE DATE WHETHER IT IS VALID, CORRECT DATE OR REAL DATE THAT SQL UNDERSTANDS (0 OR 1)
---------------------------------------------------------------------------------------------------------------------------------------------

 
/*
																		DATE AND TIME 
																				 |
		-------------------------------------|----------------------------------------------------------------
		|																	|                            |                           |
		(PART EXTRACTION)		(FORMAT CASTING)					(CALCULATIONS)								(VALIDATION)
		DAY										FORMAT										  DATEADD                      ISDATE
		MONTH									CONVERT											DATEDIFF
		YEAR									CAST				
		DATEPART
		DATENAME
		DATETRUNC
		EOMONTH

*/

--==================================================================================================================
																								--1. PART EXTRACTION
--==================================================================================================================

------------------------------------------------------------------------------------------------
-- FOR EXTRACTING PARTICULAR INFO ==> YEAR(DATE), MONTH(DATE), DAY(DATE)
------------------------------------------------------------------------------------------------
--select 
--OrderID,
--CreationTime,
--Year(CreationTime) as Year,
--Month(CreationTime) as Month,
--Day(CreationTime) as Day
--from Sales.Orders


--==================================================================================================================
																									--DATEPART()
--==================================================================================================================

----------------------------------------------------------------------------------------------------------------
--IT RETURNS A SPECIFIC PART OF DATE AS A NUMBER(INTEGER) ---> WEEKS AND QUARTERS
--SYNTAX --> DATE(PART, DATE)
--DATEPART(MONTH, ORDERDATE), DATEPART(MM, '2025-08-20')
----------------------------------------------------------------------------------------------------------------
--select 
--OrderID,
--CreationTime,
--datepart(Year, CreationTime) Year,
--datepart(month, CreationTime) Month,
--datepart(day, CreationTime) Day,
--datepart(hour, CreationTime) Hour,
--datepart(minute, CreationTime) Minutes,
--datepart(second, CreationTime) Seconds,
--datepart(quarter, CreationTime) Quarter_dp,
--datepart(week, CreationTime) week_dp
--from Sales.Orders


--==================================================================================================================
																											--DATENAME()
--==================================================================================================================

-------------------------------------------------------------------------------------------------------------------------------------
--IT WILL RETURN THE SPECIFIC PART OF THE DATE BUT IN THE STRING FORMAT( EG: AUGUST, WEDNESDAY ETC)
--DATENAME(PART, DATE)
-------------------------------------------------------------------------------------------------------------------------------------
--select 
--OrderID,
--CreationTime,
--datename(year, CreationTime) Year_dn,
--datename(month, CreationTime) Month_name,
--datename(weekday, CreationTime) weekday_name
--from Sales.Orders


--================================================================================================================================
																											--DATETRUNC()
--================================================================================================================================

-----------------------------------------------------------------------------------------------------------------------------------------------
--TRUNCATE THE DATE TO THE SPECIFIC PART
--DATETRUNC(DATEPART, DATE)
--IT KEEPS THE PART UPTO WE SPECIFY AND RESET THE OTHER PARTS TO 0 (H,M,S) AND DATE TO 1 IF WANT AND SO ON
-----------------------------------------------------------------------------------------------------------------------------------------------
--select 
--OrderID,
--CreationTime,
--datetrunc(minute, CreationTime) upto_min,
--datetrunc(hour, CreationTime) upto_hours,
--datetrunc(day, CreationTime) upto_day,
--datetrunc(month, CreationTime) upto_month,
--datetrunc(year, CreationTime) upto_year
--from Sales.Orders


--================================================================================================================================
																									--USAGE OF COUNT FUNCTION WITH DATETRUNC 
--================================================================================================================================
--select
--CreationTime
--from Sales.Orders

--select 
--Datetrunc(month,CreationTime),
--count(*)
--from Sales.Orders
--group by Datetrunc(month, CreationTime)


--================================================================================================================================
--TASK --> COUNTING THE NUMBER OF YEARS (DISTINCT) BUT HERE ALL ARE SAME SO THEIR COUNT WILL BE SHOWN AS 10
--================================================================================================================================
--select
--Datetrunc(year,CreationTime) date,
--count(*) count
--from Sales.Orders
--group by Datetrunc(year, CreationTime)


--================================================================================================================================
																												--EOMONTH()
																												--EOMONTH(DATE)
--================================================================================================================================

-----------------------------------------------------------------------------------------------------------------------------------------------
--IT RETURNS THE LAST DAY OF THE MONTH ----> IT WILL GO AND CHANGE THE DAY TO 31/30 OF THAT MONTH (LAST DAY)
-----------------------------------------------------------------------------------------------------------------------------------------------
--select 
--OrderID,
--CreationTime,
--EOMONTH(CreationTime) EndOfMonth,
--datetrunc(month, CreationTime) StartOfMonth,
--CAST(datetrunc(month,CreationTime) as Date) Starting_of_month  --Ye datetime ko sirf date me convert karta hai (time hata deta hai)
--from Sales.Orders


--================================================================================================================================
																--HOW MANY ORDERS PLACED EACH YEAR (APPLYING AGGREGATION FUNCTION IN THIS)
--================================================================================================================================
--select * from Sales.Orders

--select 
--datetrunc(year,OrderDate),
--Count(*)
--from Sales.Orders
--group by datetrunc(year ,OrderDate)


--================================================================================================================================
																								--HOW MANY ORDERS PLACED EACH MONTH
--================================================================================================================================
--select 
--OrderDate
--from Sales.Orders


--select
--datetrunc(month, OrderDate),
--count(*)
--from Sales.Orders
--group by datetrunc(month, OrderDate)


--select 
--datename(month, OrderDate) Month_name,
--count(*) count
--from Sales.Orders
--group by datename(month, OrderDate)


--================================================================================================================================
																															--DATA FILTERING
--================================================================================================================================

---------------------------------------------------------------------------------------------------
--SHOW ALL THE ORDERS THAT WERE PLACED DURNING THE MONTH OF FEBRUARY
--AVOID USING DATENAME AS IT MAKES SLOW THE PROCESSING AND EXECUTION
---------------------------------------------------------------------------------------------------
--select 
--OrderDate
--from Sales.Orders

--select
--datename(month,OrderDate) Month,
--count(*) order_placed
--from Sales.Orders
--where datename(month,OrderDate) = 'February'
--group by datename(month,OrderDate)


--------------------------------------------------------
--AVOID USING DATENAME AS ITS TIMETAKING
--------------------------------------------------------
--select 
--datename(month, OrderDate) as month,	
--count(*) order_placed
--from Sales.Orders
--where Month(OrderDate) = 2
--group by datename(month, OrderDate)

--select
--datename(month, OrderDate) as month,
--count(*) order_placed
--from Sales.Orders
--where Month(OrderDate) = 2
--group by datename(month, OrderDate)


-----------------------------------------------------------------------------------------------------------------
--ALWAYS TRY TO USE MONTH,YEAR,DAY,DATEPART FUNCTION AS THEY WORK WITH INTEGERS
-----------------------------------------------------------------------------------------------------------------
select
*
from Sales.Orders 
where Month(OrderDate) = 2

