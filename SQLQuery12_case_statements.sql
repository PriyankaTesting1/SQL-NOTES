--===================================================================================================
																				--CASE STATEMENT

--1. EVALUATES THE LIST OF CONDITIONS AND RETURNS A VALUE WHEN THE FIRST CONDITION IS MET.
--2. SQL EXECUTION STOPS ONCE THE FIRST CONDITION IS MET.
--3. SYNTAX:
					--CASE
					--	WHEN CONDITION 1 THEN RESULT 1
					--	WHEN CONDITION 2 THEN RESULT 2
					--			.
					--			.
					--			.
					--	ELSE result       --(optional value-- default null if not specified)
					--END
--====================================================================================================



--===============================================================================
																			--USE CASE OF CASE STATEMENT
																			--(CATEGORIZING DATA)

--1.MAIN PURPOSE IS DATA TRANSFORMATION (DERIVE NEW INFORMATIONS)
	 --CREATE NEW COLUMNS BASED ON THE EXISTING DATA

--2.GROUP THE DATA INTO DIFFERENT CATEGORIES BASED ON CERTAIN CONDITIONS
--================================================================================



--=====================================================================																								
																					--TASK-1
--GENERATE A REPORT SHOWING THE TOTAL SALES FOR EACH CATEGORY:
--HIGH : IF THE SALES HIGHER THAN 50
--MEDIUM : IF THE SALES BETWEEN 20 AND 50
--LOW : IF THE SALES EQUAL OR LOWER THAN 20
--=====================================================================																								
	
--------------------------------------------------------
--SORT THE RESULT FROM HIGHEST TO LOWEST
--------------------------------------------------------
use SalesDB

--select 
--OrderID,
--Sales
--from Sales.Orders

--select 
--OrderID,
--Sales,
--CASE
--	when Sales > 50 then 'High'
--	when Sales > 20 then 'Medium'
--end
--from Sales.Orders


--select
--OrderID,
--Sales,
--CASE
--	When Sales > 50 then 'High'
--	when Sales > 20 then 'Medium'
--	else 'low'
--end Category
--from Sales.Orders


--select
--Category,
--Sum(Sales) as TotalSales
--from(
--	select
--	OrderID,
--	Sales,
--	CASE
--		when Sales>50 then 'High'
--		when Sales>20 then 'Medium'
--		else 'low'
--	end Category
--	from Sales.Orders
--)t
--group by Category
--Order by TotalSales desc


--=======================================================================================================
																			--RULES OF CASE STATEMENT

--THE DATA TYPE OF THE RESULT MUST BE MATCHING
			--1.THE CONDITIONS THAT ARE RESULT IS SAME LIKE FOR EXAMPLE IT SHOULD BE STRING, INT, ETC.
			--2.IF WE TRY TO BREAK THE RULE THEN WILL GIVE US AN ERROR
--=======================================================================================================
--select
--OrderID,
--Sales,
--CASE
--	when Sales>50 then 'High'
--	when Sales>20 then 2
--	else 'low'
--end Category
--from Sales.Orders


--=======================================================================================================
																							--USE CASE
																						--MAPPING VALUES

--1. TRANSFORM THE VALUES FROM ONE FORM TO ANOTHER. (SOMETIMES DATABASE DEVELOPERS 
--STORES THE DATA AND VALUE	 INSIDE THE DATABASE AS CODES AND FLAGS). IT OPTIMISES THE 
--PERFORMANCE AS 1 & 0 ARE MORE EFFICIENT THAT	STORING THE WHOLE STRING.
--=======================================================================================================


---------------------------------------------------------------------------------------
																							--TASK-2	
--RETRIVE EMPLOYEE DETAILS WITH GENDER DISPLAYED AS FULL TEXT
---------------------------------------------------------------------------------------
--select
--* 
--from Sales.Employees

--select 
--EmployeeID,
--FirstName,
--LastName,
--case
--	when e.Gender = 'M' then 'Male'
--	when e.Gender = 'F' then 'Female'
--	else 'Not available'
--end as [fulltext Gender]
--from Sales.Employees as e


------------------------------------------------------------------------------------------
																			--TASK-3
--RETREIVE CUSTOMER DETAILS WITH ABBREVIATED COUNTRY CODE
------------------------------------------------------------------------------------------
--select * 
--from Sales.Customers


--select distinct 
--country 
--from Sales.Customers


--select
--CustomerID,
--FirstName,
--LastName,
--Country,
--case
--	when Country = 'Germany' then 'DE'
--	when Country = 'USA' then 'US'
--	else 'N/a'
--end [Abb. Country]
--from Sales.Customers


--=============================================================================================================================================
																																		--CASE STATEMENT 
																																			--QUICK FORM

--1. IT IS EASY TO USE THE QUICK FORM. BUT RECOMMENDED IS TO USE FULL FORM WHERE COMPLETE CODE LOGIC IS WITH THE STATEMENT ITSELF
--==============================================================================================================================================

------------------------------------------
--1. FULL METHOD
------------------------------------------
--CASE
--	when country = 'Germany' then 'DE'
--	when country = 'India' then 'IN'
--	when country = 'United States' then 'US'
--	when country = 'France' then 'FR'
--	when country = 'Italy' then 'IT'
--	else 'n/a'
--END


------------------------------------------
--2. QUICK METHOD
------------------------------------------
--CASE COUNTRY
--	when 'Germany' then 'DE'
--	when 'India' then 'IN'
--	when 'United States' then 'US'
--	when 'France' then 'FR'
--	when 'Italy' then 'IT'
--	else 'n/a'
--END


--select distinct 
--country
--from Sales.Customers


--select
--CustomerID,
--FirstName,
--LastName,
--Country,
--CASE
--	when Country = 'Germany' then 'GE'
--	when Country = 'USA' then 'US'
--	else 'n/a'
--end as FullMethod
--from Sales.Customers


--select
--CustomerID,
--FirstName,
--LastName,
--Country,
--CASE Country
--	when 'Germany' then 'DE'
--	when 'USA' then 'US'
--	else 'n/a'
--END as QuickMethod
--from Sales.Customers


--=====================================================================================================							
																								--USE CASE
																								--HANDLING NULLS
--REPLACE A NULL WITH A VALUE
--NULLS CAN LEAD TO INACCURATE RESULTS WHICH CAN LEAD TO WRONG DECISION MAKING
--=====================================================================================================							
										
-----------------------------------------------------------------------------------------
																					--TASK
--1.FIND THE AVERAGE SCORE OF CUSTOMERS AND TREAT NULLS AS 0
  --ADDITIONALLY PROVIDE DETAILS LIKE CUSTOMER ID AND LASTNAME
-----------------------------------------------------------------------------------------
--select *
--from Sales.Customers


--select
--CustomerID,
--LastName,
--Score,
--Case
--	when Score is null then 0
--	else score
--end ScoreClean,

--avg(
--	case
--		when Score is null then 0
--		else score
--	end) over() avgCustomerClean,

--avg(Score) over() old_avg
--from Sales.Customers


--=======================================================================================================
																								--USE CASE
																				--CONDITIONAL AGGREGATION

--1. APPLY AGGREGATION FUNCTIONS ONLY ON SUBSETS OF DATA THAT FULFULL CERTAIN CONDITIONS
--=======================================================================================================

--------------------------------------------------------------------------------------------------------------------------																			
																									--TASK
--COUNT HOW MANY TIMES EACH CUSTOMER HAS MADE AN ORDER WITH SALES GREATER THAN 30
--------------------------------------------------------------------------------------------------------------------------	
select 
OrderID,
CustomerID,
Sales
from Sales.Orders


select
OrderID,
CustomerID,
Sales,
CASE
	when Sales > 30 then 1
	else 0
end flag
from Sales.Orders
order by CustomerID


select
CustomerID,
sum(
case
	when Sales > 30 then 1
	else 0
end) TotalOrderHighSales,
count(*) TotalOrders
from Sales.Orders
group by CustomerID
