--Data defination language (ddl)
--used for the create, alter and deleting the table
use MyDatabase

/* ----------------------------------------------------------------------------------------------
Create a new table called persons 
with columns: id, person_name, birth_date, and phone 
-------------------------------------------------------------------------------------------------
*/

--create table persons(
--	id int not null,
--	person_name varchar(50) not null,
--	birth_date date,
--	phone varchar(20) not null,
--	constraint pk_persons primary key(id)
--)

--select *
--from INFORMATION_SCHEMA.COLUMNS
--where TABLE_NAME='persons'


--sp_help 'persons'

/* ----------------------------------------------------------------------------------------------
																		ALTER
-------------------------------------------------------------------------------------------------
*/

-- ADD A NEW COLUMN CALLED EMAIL TO THE PERSONS TABLE
--alter table persons
--add email varchar(50) not null
--select * from persons


-- REMOVE THE COLUMN PHONE FROM THE PERSONS TABLE
--alter table persons
--drop column phone
--select * from persons

/* ============================================================================== 
																				DROP
=============================================================================== */

--drop table persons



/* ==============================================================================
										SQL DATA MANIPULATION LANGUAGE (DML)
-----------------------------------------------------------------------------------------------
   This guide covers the essential DML commands used for inserting, updating, 
   and deleting data in database tables.

   Table of Contents:
     1. INSERT - Adding Data to Tables
     2. UPDATE - Modifying Existing Data
     3. DELETE - Removing Data from Tables
=================================================================================
*/


/* ============================================================================== 
																					INSERT
=============================================================================== */

------------------------------------------------------------------
/* #1 METHOD: MANUAL INSERT USING VALUES */
-- INSERT NEW RECORDS INTO THE CUSTOMERS TABLE
------------------------------------------------------------------

--insert into customers (id, first_name, country, score)
--values 
--	(6, 'Anna', 'USA', null),
--	(7, 'Sam', null, 100)


-------------------------------------------------------------
-- INCORRECT COLUMN ORDER 
-------------------------------------------------------------
--insert into customers (id, first_name, country, score)
--values 
--	(8, 'USA', 'Max', 100)


-------------------------------------------------------------
-- INCORRECT DATA TYPE IN VALUES
-------------------------------------------------------------
--INSERT INTO customers (id, first_name, country, score)
--VALUES 
--	('Max', 9, 'Max', NULL)


-------------------------------------------------------------
-- INSERT A NEW RECORD WITH FULL COLUMN VALUES
-------------------------------------------------------------
--INSERT INTO customers (id, first_name, country, score)
--VALUES (8, 'Max', 'USA', 368)


---------------------------------------------------------------------------------------------------
-- INSERT A NEW RECORD WITHOUT SPECIFYING COLUMN NAMES (NOT RECOMMENDED)
---------------------------------------------------------------------------------------------------
--insert into customers
--values (9, 'Andreas', 'Germany', null)


----------------------------------------------------------------------------------------------------
-- INSERT A RECORD WITH ONLY ID AND FIRST_NAME (OTHER COLUMNS WILL BE NULL OR DEFAULT VALUES)
----------------------------------------------------------------------------------------------------
--insert into customers (id, first_name)
--values(10, 'Sahra')

--insert into customers (country, id, first_name, score)
--values ('India', 11, 'Priyanka', 550)
--select * from customers

/*
================================================================================
#2 METHOD: INSERT DATA USING SELECT - MOVING DATA FROM ONE TABLE TO ANOTHER 
================================================================================
*/

------------------------------------------------------------------------------------
--COPYING ONE TABLE SELECT RESULT TO ANOTHER TABLE CONTENT:

--SELECTING DATA FROM THE TABLE AS WELL AS CREATING THE STATIC DATA IN THE TABLE TO INSERT IT INTO PERSONS
------------------------------------------------------------------------------------
--INSERT INTO persons (id, person_name, birth_date, phone)
--SELECT
--    id,
--    first_name,
--    NULL,
--    'Unknown'
--FROM customers

/* ============================================================================== 
																		 UPDATE
=============================================================================== */


----------------------------------------------------------------------------------------------------------------
--DONT UNNECESSARILY USE SET = 0 ALONE AS IT CAN UPDATE THE WHOLE TABLE COLUMN WITH 0
---------------------------------------------------------------------------------------------------------------
--update customers
--set score = 0


----------------------------------------------------------------
-- CHANGE THE SCORE OF CUSTOMER WITH ID 6 TO 0
----------------------------------------------------------------
--update customers
--	set score = 0
--where id = 6

--select * from customers where id =6


---------------------------------------------------------------------------------------------
-- UPDATE ALL CUSTOMERS WITH A NULL SCORE BY SETTING THEIR SCORE TO 0
---------------------------------------------------------------------------------------------
--update customers
--	set score = 10,
--			country = 'UK'
--where id = 10
--select * from customers where id=10

--insert into customers
--values (12, 'Rocky', 'UK', null)

--update customers 
--set score = 0
--where id =9
--select * from customers


-----------------------------------------------------------------------------------------------
-- UPDATE ALL CUSTOMERS WITH A NULL SCORE BY SETTING THEIR SCORE TO 0
-----------------------------------------------------------------------------------------------
--update customers
--set score = 0
--where score is null
--select * from customers


--==========================================================================================
																								--DELETE

--We are going to use the delete command and you should be very very careful while using it so do not use it without where condition because otherwise it id going to delete the complete table from the database always use it with a where clause
--delete from customers   ---> do not do this until you really want to delete the table

--==========================================================================================

-----------------------------------------------------------------------------------
-- SELECT CUSTOMERS WITH AN ID GREATER THAN 5 BEFORE DELETING
-----------------------------------------------------------------------------------
--select *
--from customers
--where id > 5


--------------------------------------------------------------------
-- DELETE ALL CUSTOMERS WITH AN ID GREATER THAN 5
--------------------------------------------------------------------
--delete from customers 
--where id>5
--select * from customers


----------------------------------------------------------
-- DELETE ALL DATA FROM THE PERSONS TABLE
----------------------------------------------------------
--delete from persons
--select * from persons


-------------------------------------------------------------------------------------------------
-- FASTER METHOD TO DELETE ALL ROWS, ESPECIALLY USEFUL FOR LARGE TABLES
-------------------------------------------------------------------------------------------------
--truncate table persons
--select * from persons


/* ====================================================================================
   SQL Filtering Data
-------------------------------------------------------------------------------
   This document provides an overview of SQL filtering techniques using WHERE 
   and various operators for precise data retrieval.

   Table of Contents:
     1. Comparison Operators
        - =, <>, >, >=, <, <=
     2. Logical Operators
        - AND, OR, NOT
     3. Range Filtering
        - BETWEEN
     4. Set Filtering
        - IN
     5. Pattern Matching
        - LIKE
=====================================================================================
*/

---------------------------------------------------------
-- RETRIEVE ALL CUSTOMERS FROM GERMANY.
---------------------------------------------------------
--select * from customers
--where country = 'Germany'


------------------------------------------------------------------------
-- RETRIEVE ALL CUSTOMERS WHO ARE NOT FROM GERMANY.
------------------------------------------------------------------------
--select * from customers
--where country != 'Germany'


------------------------------------------------------------------------
-- RETRIEVE ALL CUSTOMERS WHO ARE NOT FROM GERMANY.
------------------------------------------------------------------------
--select * from customers
--where country <> 'Germany'


----------------------------------------------------------------------------
-- RETRIEVE ALL CUSTOMERS WITH A SCORE GREATER THAN 500.
----------------------------------------------------------------------------
--select * from customers
--where score > 500


-------------------------------------------------------------------------
-- RETRIEVE ALL CUSTOMERS WITH A SCORE OF 500 OR MORE.
-------------------------------------------------------------------------
--select * from customers
--select * from customers where score >= 500


-----------------------------------------------------------------------
-- RETRIEVE ALL CUSTOMERS WITH A SCORE LESS THAN 500.
-----------------------------------------------------------------------
--select * from customers
--where score < 500


/* ============================================================================== 
																LOGICAL OPERATORS
=============================================================================== */

/* COMBINING CONDITIONS USING AND, OR, AND NOT */

----------------------------------------------------------------------------------------------------------
-- RETRIEVE ALL CUSTOMERS WHO ARE FROM THE USA AND HAVE A SCORE GREATER THAN 500.
----------------------------------------------------------------------------------------------------------
--select * from customers
--where score > 500 and country='USA'


---------------------------------------------------------------------------------------------------------
-- RETRIEVE ALL CUSTOMERS WHO ARE EITHER FROM THE USA OR HAVE A SCORE GREATER THAN 500.
---------------------------------------------------------------------------------------------------------
--select * from customers
--where country='USA' or score >500


-----------------------------------------------------------------------------
-- RETRIEVE ALL CUSTOMERS WITH A SCORE NOT LESS THAN 500.
-----------------------------------------------------------------------------
--select * from customers 
--where not score < 500


/* ============================================================================== 
--==============================================================================
																RANGE FILTERING - BETWEEN
--==============================================================================
=============================================================================== */


--------------------------------------------------------------------------------------------------------
-- RETRIEVE ALL CUSTOMERS WHOSE SCORE FALLS IN THE RANGE BETWEEN 100 AND 500.
--------------------------------------------------------------------------------------------------------
--select * from customers
--where score between 100 and 500


--------------------------------------------------------------
-- ALTERNATIVE METHOD (EQUIVALENT TO BETWEEN)
--------------------------------------------------------------
--select * from customers
--where score >=100 and score<=500


/* ============================================================================== 
																	 SET FILTERING - IN
=============================================================================== */

------------------------------------------------------------------------------
-- RETRIEVE ALL CUSTOMERS FROM EITHER GERMANY OR THE USA.
------------------------------------------------------------------------------
--select * from customers 
--where country='USA' or country='Germany'

--select * from customers
--where country IN ('USA' , 'Germany')

--select * from customers
--where country not in ('USA')


/* ============================================================================== 
															 PATTERN MATCHING - LIKE
=============================================================================== */

--------------------------------------------------------------------------
-- FIND ALL CUSTOMERS WHOSE FIRST NAME STARTS WITH 'M'.
--------------------------------------------------------------------------
--select first_name from customers
--where first_name like	'M%'


-----------------------------------------------------------------------
-- FIND ALL CUSTOMERS WHOSE FIRST NAME ENDS WITH 'N'.
-----------------------------------------------------------------------
--select first_name from customers
--where first_name like '%n'


----------------------------------------------------------------------
-- FIND ALL CUSTOMERS WHOSE FIRST NAME CONTAINS 'R'.
----------------------------------------------------------------------
--select * from customers
--where first_name like '%r%'


--------------------------------------------------------------------------------------------
-- FIND ALL CUSTOMERS WHOSE FIRST NAME HAS 'R' IN THE THIRD POSITION.
--------------------------------------------------------------------------------------------
--select * from customers
--select first_name from customers
--where first_name like '__r%'
