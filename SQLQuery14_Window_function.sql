
--=====================================================================================================================================================
																				  --WINDOW FUNCTIONS

																				--1. WHAT AND WHY WINDOW
																				--2. WINDOW VS GROUP BY

--1. Window functions performs calcuations (eg: aggregation) on a specific subset of data, without losing the		level of details of the rows.

--2. GROUP BY ==> Return a single row for each group (changes the granularity)
--3. WINDOW ==> Returns the result for each row. (The granularity remains the same)

--4. For simple data analytics we can use group by. Window functions can be used for advanced analytics	
--because window function contains much more extra functions than group by
--=====================================================================================================================================================


-------------------------------------------------------------------------
												--TASK-1
--1. FIND THE TOTAL SALES ACROSS ALL ORDERS
-------------------------------------------------------------------------
--use SalesDB

--select * from Sales.Orders

--select
--sum(Sales) total_sales
--from Sales.Orders


-------------------------------------------------------------
--2. FIND THE TOTAL SALES FOR EACH ORDERS
-------------------------------------------------------------
--select
--ProductID,
--Sales
--from Sales.Orders


--select --we are now splitting the data at the level of productID( then--> 10 rows, now--> 4 rows)
--ProductID,
--sum(Sales) total_group_sales
--from Sales.Orders
--group by ProductID


------------------------------------------------------------------------------------------------------------------------------------
																				--TASK-2
--FIND THE TOTAL SALES FOR EACH PRODUCT, ADDITIONALY PROVIDE DETAILS SUCH ORDER ID AND ORDER DATE
----------------------------------------------------------------------------------------------------------------------------------
--select
--OrderID,
--OrderDate,
--ProductID,
--Sales
--from Sales.Orders


--select  
-- OrderID,
-- OrderDate,
-- ProductID,
-- sum(Sales) TotalSales
-- from Sales.Orders
-- group by    --we cannot choose multiple columns using the order by independently so we will go to WINDOW Fn
-- OrderID,
-- OrderDate,
-- ProductID


 --=========================================================================================================
																							--OVER() 
																					--WINDOW FUNCTION

--OVER() IS USED TO APPLY A FUNCTION ACROSS A GROUP OF ROWS WHILE STILL KEEPING EACH ROW IN THE RESULT.
--👉 IN SHORT:
--IT LETS YOU DO CALCULATIONS “OVER” MULTIPLE ROWS WITHOUT COMBINING THEM INTO ONE ROW.
 --=========================================================================================================
--select
--ProductID,
--sum(sales) over() total_sales
--from Sales.Orders


--select
--ProductID,
--sum(Sales) over(Partition by ProductID) as TotalSalesByProduct
--from Sales.Orders


--------------------------------------------------------------------------------------------------------------------------------
--WE CAN ADD MULTIPLE COLUMNS IN THE WINDOW FUNCTIONS WITHOUT ANY ERRORS UNLIKE GROUP BY
--------------------------------------------------------------------------------------------------------------------------------
--select
--OrderID,
--ProductID,
--OrderDate,
--sum(Sales) over(partition by ProductID) as TotalSalesByProductID
--from Sales.Orders


--=============================================================================================================
																				--WINDOW FUNCTIONS

--PERFOMS CALCULATIONS WITHIN A WINDOW  ----> WINDOW FUNCTIONS PERFORM CALCULATIONS ACROSS A SET OF ROWS (CALLED A WINDOW) WHILE STILL RETURNING EACH ROW INDIVIDUALLY.

--window
				----------------------> AGGREGATE   (COUNT, SUM, AVG, MIN, MAX, MIN)
				----------------------> RANK        (ROW_NUMBER, RANK, DENSE_RANK, CUME_DIST, PERCENT_RANK, NTILE)
				----------------------> VALUE       (LEAD, LAG, FIRST_VALUE, LAST_VALUE)
															--(ANALYTICAL FUNCTIONS)
--==============================================================================================================



--=====================================================================================================
																					--OVER FUNCTION

--1. TELL THE SQL THAT THE FUNCTION USED IS A WINDOW FUNCTION
--2. IT DEFINES A WINDOW OR SUBSET OF DATA

--✅ DEFINITION
		--OVER() IS USED TO CONVERT A NORMAL FUNCTION INTO A WINDOW FUNCTION AND DEFINE THE SET OF ROWS (WINDOW) ON WHICH THE FUNCTION OPERATES.
--======================================================================================================



--=============================================================================================================================================================
																					--PARTITION BY
																					--WINDOW FUNCTION

--1. DIVIDES THE RESULT SET INTO PARTITIONS (WINDOW). IT DIVIDES THE ROWS INTO GROUPS, BASED ON THE COLUMNS
--2. WE HAVE TO DEFINE THE DIMENSION AND ITS VERY SIMILAR TO GROUP BY
--3. IF WE LET THE OVER() EMPTY THEN CALCULTION IS DONE ON ENTIRE DATASET
--4. IF WE PROVIDE THE OVER(PARTITION BY) THEN IT WILL DIVIDE THE ENTIRE DATA INTO DIFFERENT WINDOWS AND THEN AGGREGATION WILL BE APPLIED TO THESE DIFFERENT WINDOWS
--=============================================================================================================================================================


-----------------------------------------------------------------------------------------------------------------------------------
																						--TASK-2
--FIND THE TOTAL SALES ACROSS ALL ORDERS ADDITONALLY PROVIDE DETAILS SUCH AS ORDERID, ORDERDATE
-----------------------------------------------------------------------------------------------------------------------------------
--use SalesDB

--select
--OrderID,
--OrderDate,
--sum(Sales) over() as Total_sales
--from Sales.Orders

---------------------------------------------------------------------------------------------------------------------------------------
--FIND THE TOTAL SALES FOR EACH PRODUCT ADDITONALLY PROVIDE DETAILS SUCH AS ORDER ID AND ORDER DATE
---------------------------------------------------------------------------------------------------------------------------------------
--select
--OrderID,
--OrderDate,
--ProductID,
--Sales,
--sum(Sales) over() as Total_sales,
--sum(Sales) over(Partition by ProductID) as totalSalesByProduct
--from Sales.Orders


---------------------------------------------------------------------------------------------------------------------------------------
																							--TASK-3
--FIND THE TOTAL SALES FOR EACH COMBINATION OF PRODUCT AND ORDER STATUS
---------------------------------------------------------------------------------------------------------------------------------------
--select
--OrderID,
--ProductID, 
--OrderStatus,
--Sales,
--sum(Sales) over(Partition by ProductID) SalesByProducts,
--sum(Sales) over(Partition by ProductID, OrderStatus) SalesByProductAndStatus
--from Sales.Orders



--=======================================================================================================
																						--ORDER BY 
																				--(WINDOW FUNCTION)

--1. IT WILL SORT THE DATA WITHIN THE WINDOW (ASC/DESC)
--2.	--AGGREGATE is optional, 
			--RANK is must, 
			--VALUE FUNCTION is also must
--=======================================================================================================


---------------------------------------------------------------------------------------------------------------------------------------------------------------------
																													--TASK-4
--RANK EACH ORDER BASED ON THEIR SALES FROM HIGHEST TO LOWEST, ADDIONALLY PROVIDE DETAILS SUCH AS ORDERID, AND ORDERDATE
---------------------------------------------------------------------------------------------------------------------------------------------------------------------
--select
--OrderID,
--OrderDate,
--Sales,
--rank() over(Order by Sales) RankSales
--from Sales.Orders


--select
--ProductID,
--OrderID,
--OrderDate,
--Sales,
--rank() Over(Partition by ProductID order by Sales desc) RankByProduct
--from Sales.Orders



--========================================================================================================
																				  --WINDOW FRAME

--1.
		--ROWS       --------------------|
		--UNBOUNDED  --------------------|-----WINDOW FRAME CLAUSE
		--PRCEEDING  --------------------|

--2. DEFINES THE SUBSET OF ROWS WITHIN EACH WINDOW THAT IS RELEVANT FOR THE CALCULATION.
--3. FOCUS AND SPECIFY THE SUBSET OF WINDOW
--4. FRAME CLAUSE CAN ONLY BE USED TOGETHER WITH ORDER BY CLAUSE (IT IS MUST).
--5. UNBOUNDED ==> THE LAST POSSIBLE ROW WITHIN A WINDOW.

--6.🔹 WINDOW FRAME (SIMPLE DEFINITION)
		--👉 WINDOW FRAME = A SMALLER SUBSET OF ROWS INSIDE THE WINDOW USED FOR CALCULATION.
		--OVER() → DEFINES THE WINDOW (BIG GROUP)
		--FRAME → DEFINES WHICH ROWS INSIDE THAT WINDOW TO ACTUALLY USE.

--7. UNBOUNDED PRECEDING → from the first row
		--UNBOUNDED FOLLOWING → till the last row
--========================================================================================================
--select
--OrderID,
--OrderDate,
--OrderStatus,
--Sales
--from Sales.Orders


--select distinct
--orderStatus
--from Sales.Orders


--select
--OrderID,
--OrderDate, 
--orderStatus,
--Sales,
--sum(Sales) over(partition by OrderStatus order by OrderDate rows between CURRENT ROW and 2 FOLLOWING) TotalSales
--from Sales.Orders


--==========================================================================================================
																						--COMPACT FRAME

--FOR ONLY PRECEEDING, THE CURRENT ROW CAN BE SKIPPED
--1. NORMAL FORM ===> ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING
--2. SHORT FORM  ===>  ROWS 2 FOLLOWING
--==========================================================================================================
--select
--OrderID,
--OrderDate,
--OrderStatus,
--Sales,
--sum(Sales) over(partition by orderStatus order by OrderDate rows between 2 Preceding and current row) TotalSales
--from Sales.Orders


--select
--OrderID,
--OrderDate,
--OrderStatus,
--Sales,
--sum(Sales) over(partition by OrderStatus order by OrderDate 
--rows 2 Preceding) TotalSales
--from Sales.Orders


--select
--OrderID,
--OrderDate,
--Orderstatus,
--Sales,
--sum(Sales) over(partition by orderStatus order by OrderDate
--rows between unbounded preceding and current row) as TotalSales
--from Sales.Orders


--select
--OrderID,
--OrderDate,
--Orderstatus,
--Sales,
--sum(Sales) over(partition by orderStatus order by OrderDate
--rows unbounded preceding) as TotalSales
--from Sales.Orders


-----------------------------------------------------------------------------------------
--WHY ERROR?
--ROWS UNBOUNDED FOLLOWING --------> AKELA LIKHA HAI
--SQL KO SAMAJH NAHI AATA START KAUNSA HAI
--ISLIYE ERROR AATA HAI
--CONCEPTUALLY:
--UNBOUNDED FOLLOWING MATLAB: CURRENT ROW SE LEKE LAST ROW TAK
--LEKIN AGAR AAP START NAHI BOLTE, SQL CONFUSE HO JATA HAI
-----------------------------------------------------------------------------------------
--select  --will give you an error
--OrderID,
--OrderDate,
--OrderStatus,
--Sales,
--sum(Sales) over(Partition by orderStatus order by OrderDate
--rows unbounded following) as TotalSales
--from Sales.Orders


--select  --will give you an error
--OrderID,
--OrderDate,
--OrderStatus,
--Sales,
--sum(Sales) over(Partition by orderStatus order by OrderDate
--rows 1 following) as TotalSales
--from Sales.Orders


--=========================================================================================================
																						--DEFAULT FRAME

--1. SQL USES DEFAULT FRAME, IF ORDER BY USED WITHOUT FRAME
--2. DEFAULT FRAME ====> ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
--=========================================================================================================
--select
--OrderID,
--OrderDate,
--OrderStatus,
--Sales,
--sum(Sales) over(partition by OrderStatus order by OrderDate) as totalSales
--from Sales.Orders


------------------------------------------------------------------------------------
--WE ARE GOING TO GET SAME OUTPUT WITH PROVIDING FRAME VALUE
------------------------------------------------------------------------------------
--select
--OrderID,
--OrderDate,
--OrderStatus,
--Sales,
--sum(Sales) over(partition by OrderStatus order by OrderDate
--rows between unbounded preceding and current row) as TotalSales
--from Sales.Orders


------------------------------------------------------------------------------------------------------------
--WE ARE GOING TO GET SAME OUTPUT WITH PROVIDING FRAME VALUE BUT SHORTCUT WAY
------------------------------------------------------------------------------------------------------------
--select
--OrderID,
--OrderDate,
--OrderStatus,
--Sales,
--sum(Sales) over(partition by OrderStatus order by OrderDate
--rows unbounded preceding) as TotalSales
--from Sales.Orders


--========================================================================================================
																						--WINDOW FUNCTION
																						   --4x RULE
--========================================================================================================


------------------------------------------------------------------------------------------------------------------------
--RULE 1. =========> WINDOW FUNCTIONS CAN USED ONLY IN THE "SELECT" AND "ORDER BY" CLAUSES
------------------------------------------------------------------------------------------------------------------------
--select
--OrderID,
--OrderDate,
--OrderStatus,
--Sales,
--sum(Sales) over(partition by OrderStatus) TotalSales
--from Sales.Orders
--order by sum(Sales) over(partition by OrderStatus) desc


-------------------------------------------------------------------------------
--1. WINDOW FUNCTIONS CANNOT BE USED TO FILTER DATA
-------------------------------------------------------------------------------
--select
--OrderID,
--OrderDate,
--OrderStatus,
--Sales,
--sum(Sales) over(partition by OrderStatus) TotalSales
--from Sales.Orders
--where sum(Sales) over(Partition by OrderStatus) > 100
--group by sum(Sales) over(Partition by OrderStatus)


--------------------------------------------------------------------------------------------------------------------------
--RULE 2: ===========> NESTING WINDOW FUNCTIONS IS NOT ALLOWED:::::::::::::::::::::::::::::::::::::::::::
--------------------------------------------------------------------------------------------------------------------------
--select
--OrderID,
--OrderDate,
--OrderStatus,
--Sales,
--sum(Sales) over(partition by OrderStatus) as TotalSales
--from Sales.Orders


--select
--OrderID,
--OrderDate,
--OrderStatus,
--Sales,
--sum(sum(Sales) over(partition by OrderStatus)) over(partition by OrderStatus) as TotalSales
--from Sales.Orders


------------------------------------------------------------------------------------------------------------
--RULE 3 : =	===========> SQL EXECUTES WINDOW FUNCTION AFTER WHERE CLAUSE
------------------------------------------------------------------------------------------------------------
--select
--ProductID,
--OrderID,
--OrderDate,
--OrderStatus,
--Sales,
--sum(Sales) over(partition by OrderStatus) TotalSales
--from Sales.Orders


--select distinct
--ProductID
--from Sales.Orders


-- select
--productID,
--OrderID,
--OrderDate,
--OrderStatus,
--Sales, 
--Sum(Sales) over(partition by OrderStatus) TotalSales
--from Sales.Orders
--where ProductID in (101,102)

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
--RULE 4: =======> WINDOW FUNCTION CAN BE USED TOGETHER WITH GROUP BY IN THE SAME QUERY, ONLY IF THE SAME COLUMNS ARE USED
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
																									--------------------------------
																														--TASK
																									--------------------------------
--~~~~~~~~~~~~~~~~~~~~~`~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
--1. RANK CUSTOMER BASED ON THEIR TOTAL SALES
--ANYTING THAT WE ARE USING INSIDE THE WINDOW FUNCTION SHOULD BE PART OF THE GROUP BY
--~~~~~~~~~~~~~~~~~~~~~`~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
--select 
--CustomerID,
--count(CustomerID) as OccuranceOfCustomer
--from Sales.Orders
--group by CustomerID


--select
--CustomerID,
--Sales,
--sum(Sales) over(Partition by CustomerID) EachCustomerSales
--from Sales.Orders
--order by sum(Sales) over(Partition by CustomerID) 


select
CustomerID,
--count(*) 
sum(Sales) as totalsales,
Rank() over(order by sum(Sales) desc) as RankSales,   --included in window fn as well as group by
Rank() over(order by CustomerID desc) as rankingByCustomerID
--Rank() over(order by Sales desc) as RankingBySales  --Error: because Sales is not part of group by
from Sales.Orders
group by CustomerID
--order by sum(Sales)


--=========================================================================================================
/*
											
																			--WINDOW FUNCTION SUMMARY


1. PERFOMS CALCULATIONS ON THE SUBSET OF DATA WITHOUT LOSING DETAILS

2. WINDOW FUNCTION VS GROUP BY
		1. Window functions are more powerful and dynamic than group by
		2. Data Analysis
					        |
		         ------------------
						 |								|
					Advanced					Simple
		(WINDOW FUNCTIONS)		(GROUP BY)

		3. Use group by + window in the same query, only if same columns used

3. WINDOW FUNCTION COMPONENTS
		1. Window function + Window Defination (OVER())
																|
																|-------Divide Data (Partition by)
																|-------Sort Data (Order by) 
																|-------Define Subset (FRAME)


4. RULES OF WINDOW FUNCTION
		1. Nesting is not allowed
		2. Window can only be used in SELECT and ORDER BY
		3. SQL executes window after filtering data using WHERE
*/
															 