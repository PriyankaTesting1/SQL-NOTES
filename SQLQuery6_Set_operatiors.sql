																			
																			--SET OPERATORS

/* ==============================================================================
   SQL SET Operations
-------------------------------------------------------------------------------
   SQL set operations enable you to combine results from multiple queries
   into a single result set. This script demonstrates the rules and usage of
   set operations, including UNION, UNION ALL, EXCEPT, and INTERSECT.
   
   Table of Contents:
     1. SQL Operation Rules
     2. UNION
     3. UNION ALL
     4. EXCEPT
     5. INTERSECT
=================================================================================
*/

Use SalesDB

----------------------------------------------------------------------------------------
																		--RULE 1
--ORDER BY CAN BE USED ONLY ONCE AT THE END OF THE QUERY 
----------------------------------------------------------------------------------------


-----------------------------------------------------------------------------------------------------------
																						--RULE 2
--UNION SET OPERATOR ( NUMBER OF COLUMNS MUST BE SAME THEN IT WILL APPEND THE DATA IN ROWS)
-----------------------------------------------------------------------------------------------------------
--select * from Sales.Customers
--select * from Sales.Employees

--select firstname,lastname from Sales.Customers
--union
--select firstname, lastname from Sales.Employees


----------------------------------------------------------------------------------------
--ERROR IF WE USE UNEQUAL NUMBER OF COLUMNS 
----------------------------------------------------------------------------------------
--select * from Sales.Customers
--select * from Sales.Employees

--select firstname, lastname, country from Sales.Customers 
--union
--select firstname, lastname from Sales.Employees


--------------------------------------------------------------------------------------------------------
																				--RULE 3
--THE DATA TYPE MUST MATCH OR EQUAL WHEN USING UNION TO JOIN THE COLUMNS OTHERWISE THERE WILL BE ERROR
--FIRSTNAME AND LASTNAME IN BOTH THE THE TABLES HAVE SAME DATATYPE THAT IS VARCHAR THATS WHY THE GET ADDED
--------------------------------------------------------------------------------------------------------
--select CustomerID, lastname from Sales.Customers
--union
--select firstname, lastname from Sales.Employees


---------------------------------------------------------------------------------------------------------
																					--RULE 4
--ORDER OF COLUMN MUST BE SAME OTHERWISE IT WILL BE WRONG RESULT OR IT COULD PRODUCE AN ERROR
---------------------------------------------------------------------------------------------------------
--select * from Sales.Customers
--select * from Sales.Employees

--select CustomerID, lastname from Sales.Customers
--union 
--select lastname, EmployeeID from Sales.Employees


---------------------------------------------------------------------------------------------------------
																				--RULE 5
--THE COLUMN NAME IN RESULT SET ARE DETERMINED BY THE COLUMN NAME SPECIFIED IN THE FIRST QUERY
--FIRST QUERY IS RESPONSIBLE FOR THE NAMING OF THE COLUMNS
--ALIAS GIVEN TO THE FIRST QUERY
--THE COLUMN NAMES IN THE RESULT SET ARE DETERMINED BY THE COLUMN NAMES SPECIFIED IN THE FIRST SELECT STATEMENT.
---------------------------------------------------------------------------------------------------------
--select * from Sales.Customers
--select * from Sales.Employees

--select 
--customerID as ID, 
--firstname as Last_name
--from Sales.Customers
--union
--select 
--employeeID , 
--firstname 
--from Sales.Employees


---------------------------------------------------------------------------------------------------------
--THIS WILL NOT WORK IF WE TRY TO GIVE THE THE NAME TO SECOND QUERY BECAUSE SQL TAKES PRIORITY ONLY OF THOSE PRESENT IN FIRST QUERY COLUMNS OR THEIR ALIAS NAMES
---------------------------------------------------------------------------------------------------------
--select 
--customerID,
--firstname
--from Sales.Customers

--union

--select 
--EmployeeID as newID,
--firstname as First_name
--from Sales.Employees


------------------------------------------------------------------------------------------------------------
																						--RULE 6
--MATCHING THE CORRECT COLUMNS BECAUSE IF THE DATATYOE OF TWO COLUMNS ARE SAME BUT THEY CONTAINS TOTALLY DIFFERENT INFORMATION IN THEM THEN IT CAN CREATE A MISTAKES AND WRONG OUTPUTS
------------------------------------------------------------------------------------------------------------
--select
--firstname,
--lastname
--from Sales.Customers

--union 

--select 
--lastname,
--firstname
--from Sales.Employees


--====================================================================================
---------------------------------------------------------------------------------------------------------
/*
SUMMARZING
RULE 1: ORDER BY CAN BE USED ONLY ONCE
RULE 2: SAME NUMBER OF COLUMNS
RULE 3: MATCHING DATA TYPES
RULE 4: SAME NUMBER OF COLUMNS
RULE 5: FIRST QUERY CONTROL ALIASES
RULE 6: MAPPING CORRECT COLUMNS
*/
---------------------------------------------------------------------------------------------------------
--=====================================================================================


---------------------------------------------------------------------------------------------------------
--UNION (ONLY DISTINCT ROWS WILL BE ADDED, NOT DUPLICATES ARE FOUND)
---------------------------------------------------------------------------------------------------------
--select * from Sales.Customers
--select * from Sales.Employees

--select 
--firstname,
--lastname
--from Sales.customers

--UNION

--select 
--firstname,
--lastname
--from Sales.Employees


---------------------------------------------------------------------------------------------------------
--UNION ALL (IT RETUNS ALL THE ROWS ALONG WITH THE DUPLICATES)
---------------------------------------------------------------------------------------------------------

--select 
--firstname,
--lastname
--from Sales.Customers

--UNION ALL
 
--select 
--firstname,
--lastname
--from Sales.Employees


---------------------------------------------------------------------------------------------------------
--EXCEPT (IT RETURNS THE DISTINCT ROWS FROM THE FIRST QUERY THAT ARE NOT FOUND IN SECOND QUERY)
---------------------------------------------------------------------------------------------------------
--select * from Sales.Customers
--select * from Sales.Employees

--select
--firstname,
--lastname
--from Sales.Customers

--EXCEPT

--select 
--firstname,
--lastname
--from Sales.Employees


---------------------------------------------------------------------------------------------------------
--INTERSECT (RETURNS THE COMMON ROWS BEWTEEN TWO TABLES
---------------------------------------------------------------------------------------------------------
--select * from Sales.Customers
--select * from Sales.Employees

--Select
--firstname,
--lastname
--from Sales.Customers

--INTERSECT

--select 
--firstname,
--lastname
--from Sales.Employees


---------------------------------------------------------------------------------------------------------
--ORDERS ARE STORED IN DIFFERENT TABLES (ORDERS AND ORDERARCHIVE)
--COMBINE ALL ORDERS IN ONE REPORT WITHOUT DUPLICATES
---------------------------------------------------------------------------------------------------------
--select * from Sales.Orders
--select * from Sales.OrdersArchive

--select * from Sales.Orders
--UNION
--select * from Sales.OrdersArchive


---------------------------------------------------------------------------------------------------------
--USE THIS WAY YOU CAN INCREASE THE CHANCES TO DATA GET CORRECTLY MAPPED FROM ONE TABLE TO ANOTHER
--ALWAYS CHECK THE ORDER OF THE COLUMNS AS IT CAN CREATE PROBLEM LALTER OR INCORRECT DATA 
--ALWAYS TRY TO GIVE THE NAME OF THE SOURCE TABLE TO KNOW FROM WHICH TABLE THE DATA HAS BEEN TAKEN
--WHEN JOINING TWO OR MORE TABLES THAT HAVE COLUMNS WITH IDENTICAL NAMES, ALIASES PREVENT AMBIGUITY BY GIVING EACH COLUMN A UNIQUE NAME.
---------------------------------------------------------------------------------------------------------
select * from Sales.orders
select * from Sales.ordersArchive

select 
'Orders' as sourcetable,
[OrderID]
,[ProductID]
,[CustomerID]
,[SalesPersonID]
,[OrderDate]
,[ShipDate]
,[OrderStatus]
,[ShipAddress]
,[BillAddress]
,[Quantity]
,[Sales]
,[CreationTime]
from Sales.Orders

UNION

select 
'OrdersArchive' as sourcetable,
[OrderID]
,[ProductID]
,[CustomerID]
,[SalesPersonID]
,[OrderDate]
,[ShipDate]
,[OrderStatus]
,[ShipAddress]
,[BillAddress]
,[Quantity]
,[Sales]
,[CreationTime]
from Sales.OrdersArchive


---------------------------------------------------------------------------------------------------------
																	--DATA COMPLETENESS CHECK

--EXCEPT CAN BE USED TO COMPARE TO DETECT DISPERENIES BETWEEN DATABASE

--EXCEPT IS USED IN ANOTHER WAY TO CHECK WHETHER TWO TABLES ARE IDENTICAL OR NOT FOR THIS YOU NEED TO APPLY EXCEPT IN TABLE A TO B THEN AGAIN TABLE B TO A IF WE FOUND THAT THAT BOTH GIVES AN EMPTY RESULT THEN IT MEANS TABLES ARE IDENTICAL AND WE HAVE NOTHING TO UPDATE
---------------------------------------------------------------------------------------------------------



--============================================================================
--SET OPERATOR SUMMARY
--1.DEFINATION -----> combines result of multiple queries into a single result set
--2.TYPES ---> union, union all, except, intersect
--3.RULES: 
--				 (i) same number of columns, data types, order of columns,
--				 (ii) 1st query controls the column names
--4.USE CASES:
--					(i) combine information (union, union all)
--					(ii) data detection ( except)
--					(iii) data completeness check ( except)
--============================================================================
