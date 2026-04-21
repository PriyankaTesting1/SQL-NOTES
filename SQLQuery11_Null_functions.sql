/* ======================================================================================================
																							SQL NULL FUNCTIONS
---------------------------------------------------------------------------------------------------------------------------
   This script highlights essential SQL functions for managing NULL values.
   It demonstrates how to handle NULLs in data aggregation, mathematical operations,
   sorting, and comparisons. These techniques help maintain data integrity 
   and ensure accurate query results.

   Table of Contents:
     1. Handle NULL - Data Aggregation
     2. Handle NULL - Mathematical Operators
     3. Handle NULL - Sorting Data
     4. NULLIF - Division by Zero
     5. IS NULL - IS NOT NULL
     6. LEFT ANTI JOIN
     7. NULLs vs Empty String vs Blank Spaces
=========================================================================================================
*/


----------------------------------------------------------------------------------------
--NULL FUNCTION

--WHAT IS A NULL?
--1. Null means nothing, unknown
--2. Null is not equal to anything
		--> NULL IS NOT ZERO
		--> NULL IS NOT EMPTY STRING
		--> NULL IS NOT A BLANK SPACE
----------------------------------------------------------------------------------------



--=============================================================================================================================================
																																				--REPLACING VALUES
--=============================================================================================================================================
--WHEN WE HAVE NULLS IN OUR TABLE AND WE HAVE TO REPLACE IT WITH A VALUE THEN WE WILL USE TWO FUNCTIONS
--1. ISNULL
--2. COALESCE


--WHEN WE HAVE A TABLE WITH A VALUE AND WE WANT TO CONVERT IT INTO THE NULL THEN WE HAVE TO USE
--1. NULLIF
--======================================================================================================



--======================================================================================================
																--CHECKING FOR NULLS

--TO check whether the value is null then we will use 
--1.IS NULL (TRUE)
--2. IS NOT NULL (FALSE)
--======================================================================================================


---------------------------------------------------------------------------------------------
																			--1.ISNULL()
---------------------------------------------------------------------------------------------
--REPLACES NULL WITH A SPECIFIED VALUE
--SYNTAX ==> ISNULL(VALUE, REPLACEMENT_VALUE)
--DEFAULT VALUE IS 'UNKNOWN'


---------------------------------------------------------------------------------------------
																			--2.COALESCE()
---------------------------------------------------------------------------------------------
--RETURNS THE FIRST NON-NULL VALUES FROM A LIST
--SYNTAX====>
					--COALESCE(value1, value2, value3...)
					--Coalesce(shipping_address, 'unknown')
					--Coalesce(shipping_address, billing_address)
					--Coalesce(shipping_address, billing_address, 'unknown')


--==================================================================================================
																				--ISNULL VS COALESCE

-----------------------                        -------------------------																				 
--ISNULL                                         COALESCE
-----------------------                        -------------------------
--1.Limited to 2 values                       1.Unlimited Values can be given
--2.Fast                                     2.Slow
--3.Interpretetion difference                 3.Available in all databases
	--sql server = ISNULL
	--Oracle = NVL
	--MySQL = IFNULL
--==================================================================================================


--==================================================================================================
																--ISNULL AND COALESCE USE CASE
--1. handle the null before doing any data aggregation
--2. In calculations the null gets totally ignored (for eg-- sum(), avg(), count(), min(), max() etc.)
--==================================================================================================



------------------------------------------------------------------------------------------------------------------------------------
																										--TASK 1
--FIND THE AVERAGE SCORES OF THE CUSTOMERS
------------------------------------------------------------------------------------------------------------------------------------
use SalesDB

--select 
--* 
--from Sales.Customers


--select
--CustomerID,
--Score,
--avg(Score) over() as avgScore,
--coalesce(Score,0) removingNull,
--avg(Coalesce(Score,0)) over() avgScore2
--from Sales.Customers


-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
																																						--TASK 2
--HANDLE THE NULL BEFORE ANY MATHEMATICAL OPERATIONS
--Q1. DISPLAY THE FULL NAME OF CUSTOMERS IN A SINGLE FIELD BY MERGING THEIR FIRST AND LAST NAME AND ADD 10 POINTS TO EACH CUSTOMERS SCORE.
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--select
--*
--from Sales.Customers


--select 
--CustomerID,
--Score,
--FirstName,
--LastName,
--FirstName + ' ' + LastName as fullname_with_null,
--FirstName + ' ' + coalesce(LastName, '') as Fullname,
--coalesce(Score,0) + 10 as newScore
--from Sales.Customers

	
--select
--CustomerID,
--FirstName,
--LastName,
--Score,
--FirstName + ' ' + coalesce(LastName, 'wagon') as fullname,
--coalesce(Score,0) + 10 as NewScore
--from Sales.Customers


----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
																																				--ISNULL \ COALESCE
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--HANDLE THE NULL BEFORE JOINING THE TABLE

--1. IF THERE ARE NULL OR MISSING VALUES WHILE JOINING THE TABLE THEN IT CAN CREATE VERY BIG PROBLEMS.

--2. HANDLE THE NULL BEFORE SORTING THE DATA.
		 --1. SQL WILL SHOW UO THE NULL AT THE START NOT BECAUSE THE NULL IS THE LOWEST VALUE, AND BELOW THAT WE HAVE LOWEST VALUE (ORDER BY ===> ASC)
		 --2. ARRANGING DATA FROM HIGHEST TO LOWEST (DESC) THEN IT WILL BE PLACING THE NULL AT THE END NOT	BECAUSE THE VALUE OF NULL IS LOWEST	  (ORDER BY ===> DESC)



----------------------------------------------------------------------------------------------------------------------------------------------------------------------------
																																					--TASK 4
--SORTING THE CUSTOMERS WITH FROM LOWEST TO THE HIGHEST SCORE
--WITH NULLS APPEARING AT THE LAST
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--select
--CustomerID,
--Score
--from Sales.Customers
--Order by Score asc


--select
--CustomerID,
--Score,
--coalesce(Score,0) as new_score
--from Sales.Customers
--order by Score asc


--=========================================================================================================================================
																											--HANDLING OF NULL CAN BE DONE IN 2 WAYS:-

--1. LAZY WAY ===> REPLACE THE NUMBER WITH VERY BIG NUMBER
		--IT WILL SHOW THE ACTUAL VALUE TO BE PLACED AT TOP AND ARRANGED AND THEN PUT THE NULLS AT THE END
--=========================================================================================================================================
--select
--CustomerID,
--Score,
--coalesce(Score, 99999) newScore
--from Sales.Customers
--Order by coalesce(Score, 99999)


------------------------------------------------------------------
--2.PROFFESSIONAL WAY
------------------------------------------------------------------
--select
--CustomerID,
--Score,
--CASE WHEN Score IS NULL THEN 1 ELSE 0 END Check_null
--from Sales.Customers
--order by CASE when Score is null then 1 else 0 end, Score


--select
--CustomerID,
--Score
--from Sales.Customers
--order by case when score is null then 1 else 0 end, Score


------------------------------------------------------------------------------------------------------------------------------------------------------------------
																																--NULLIF FUNCTION()
------------------------------------------------------------------------------------------------------------------------------------------------------------------
--COMPARES TWO EXPRESSIONS RETUNS:-
--=== 1. Null if they are equal
--=== 2. First Value, If they are not equal
--SYNTAX ---> NULLIF(vALUE1, VALUE2)


--NULL IF USE CASE
--1. divison by zero ---> preventing the errr divding by zero


--------------------------------------------------------------------------------------------------------------																			
																								--TASK
--FIND THE SALES PRICE FOR EACH ORDER BY DIVIDING SALES BY QUANTITY
--HERE WE WILL PLACE 0 AS NULL AS NULL HERE IS BETTER THAN THE 0 
--------------------------------------------------------------------------------------------------------------							
--select
--OrderID,
--Sales,
--quantity
--from Sales.Orders


--select
--OrderID,
--Sales,
--quantity,
--sales/quantity as price       --one quantity is 0 as well so it will give zero divison error
--from Sales.Orders


--select
--OrderID,
--Sales,
--quantity,
--Sales/Nullif(quantity,0) as PRICE
--from Sales.Orders


--=======================================================================================================
																			--IS NULL / IS NOT NULL

--1. IS NULL ----> Return true if the value is null otherwise it returns false
--2. IS NOT NULL -----> It returns true if the value is not null otherwise it returns false
--3. Returns TRUE or FALSE as a result
--4. SYNTAX : VALUE IS NULL
						--VALUE IS NOT NULL
--=====================================================================================================


--------------------------------------------------------------------------------------------------------
																					--IS NULL USE CASE
																					--FILTERING DATA

--1. SEARCHING FOR MISSING INFORMATION OR NULLS
--------------------------------------------------------------------------------------------------------


-----------------------------------------------------------------------------------------
																				--TASK
--IDENTIFY THE CUSTOMERS WHO HAS NO SCORES
-----------------------------------------------------------------------------------------
--select * from Sales.Customers

--select 
--*
--from Sales.Customers
--where Score IS NULL


-----------------------------------------------------------------
--SHOW ALL THE CUSTOMERS WHO HAVE SCORES
-----------------------------------------------------------------
--select
--*
--from Sales.Customers
--where Score IS NOT NULL


--=======================================================================================================
																							--JOINS WITH IS NULL
--TASK ===> LIST ALL THE DETAILS FOR CUSTOMERS WHO HAVE NOT PLACED ANY ORDER
--LEFT ANTI JOIN ==> ALL ROWS FROM THE LEFT TABLE WITHOUT MATCHES IN THE RIGHT TABLE
--=======================================================================================================

--select * from Sales.Customers
--select * from Sales.Orders

--select
--c.*,
--o.OrderID
--from Sales.Customers as c
--left join Sales.Orders as o
--on c.CustomerID = o.CustomerID
--where o.CustomerID is null


--======================================================================================================
																				--NULL VS EMPTY VS SPACE

--1. NULL ==> Means nothing, unknown
--2. EMPTY STRING ==> Empty string has 0 characters
--3. SPACE ==> String value has one or more space characters
--======================================================================================================

-----------------------------------------------------------------------------------------------------------------------------------------
--FOR NOW DONT WORRY ABOUT THE CODE JUST CONSIDER THE OUTPUT WE WILL LEARN IN UPCOMING FUTURE
-----------------------------------------------------------------------------------------------------------------------------------------
--;WITH Orders AS (
--SELECT 1 ID, 'A' Category UNION
--SELECT 2, NULL UNION
--SELECT 3, '' UNION
--SELECT 4, ' ' UNION
--SELECT 5, '   '
--)																				
--select
--*,
--len(Category) as normal_len,
--datalength(Category) category_len         --more precise and correct than length (len does not count space)
--from Orders


--======================================================================================================
																						--HANDLING NULLS
																							--DATA POLICIES
--DATA POLICY DEFINATION ====> SET OF RULES THAT DEFINE HOW DATA SHOULD BE HANDLED
--======================================================================================================


------------------------------------------------------------------------------------------------
																			--DATA POLICY 
--1. ONLY USE NULLS AND EMPTY STRINGS BUT AVOID BLANK SPACES
------------------------------------------------------------------------------------------------
--;WITH Orders AS (
--SELECT 1 ID, 'A' Category UNION
--SELECT 2, NULL UNION
--SELECT 3, '' UNION
--SELECT 4, ' ' UNION
--SELECT 5, '   '
--)																				
--select
--*,
--Datalength(Category) as length_with_spaces,
--Datalength(TRIM(Category)) as policy1  --we are sure after trim awe have empty string or null
--from Orders


--------------------------------------------------------------------------------------------------
																			--DATA POLICY
--2. ONLY USE NULLS AND AVOID EMPTY STRING AND BLANK SPACES

--🔹 NULLIF(A, B) KA STRUCTURE
--A → MAIN VALUE (JO CHECK HO RAHI HAI)
--B → CONDITION VALUE (JIS SE COMPARE HO RAHA HAI)
		--👉 MATLAB:
		--“AGAR A == B HO JAYE → NULL RETURN KARO”
--------------------------------------------------------------------------------------------------
--;WITH Orders AS (
--SELECT 1 ID, 'A' Category UNION
--SELECT 2, NULL UNION
--SELECT 3, '' UNION
--SELECT 4, ' ' UNION
--SELECT 5, '   '
--)
--select
--*,
--TRIM(Category) as policy1,
--Nullif(TRIM(Category), '') as Policy2
--from Orders


------------------------------------------------------------------------------------------------------------------------------------
																			--DATA POLICY
--3. USE THE DEFAULT VALUE "UNKNOWN" AND AVOID USING NULLS, EMPTY STRINGS AND BLANK SPACES
------------------------------------------------------------------------------------------------------------------------------------
--;WITH Orders AS (
--SELECT 1 ID, 'A' Category UNION
--SELECT 2, NULL UNION
--SELECT 3, '' UNION
--SELECT 4, ' ' UNION
--SELECT 5, '   '
--)
--select
--*,
--TRIM(Category) as policy1,
--Nullif(TRIM(Category), '') as Policy2,
--Coalesce(Nullif(Trim(category), ''), 'unknown') as policy3
--from Orders



--=========================================================================================================================================
																															--SUMMARY OF NULL FUNCTION

--1. NULLS SPECIAL MARKERS MEANS MISSING VALUES
--2. USING NULLS CAN OPTIMIZE STORAGE AND PERFORMANCE

																					-------------------------------
																								--FUNCTIONS
																					-------------------------------

--1.COALESCE/NULL ==> Replace null with value
--2.NULLIF ==> Replace value with null
--3.IS NULL/ IS NOT NULL ==> To check if the values are null or not in the form of true and false

																					-------------------------------
																								--HANDLE NULLS
																					-------------------------------
--1.Handle nulls ==> Data Aggregation
--2.Handle nulls ==> Mathematical Operations
--3.Handle nulls ==> Joining Tables
--4.Handle nulls ==> Sorting Data
--5.Finding Unmatched Data ==> Left anti join
--6.Data Policies ==> 1.Nulls
--										2.Default values

--=========================================================================================================================================
