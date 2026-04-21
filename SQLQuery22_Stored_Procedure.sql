

																						--STORED PROCEDURE
																									--BASICS

/*
--Procedure Syntax:

CREATE PROCEDURE Procedure-Name AS (
BEGIN
		--SQL statment goes here                                  --------> Store Procedure defination
END

EXEC PROCEDURE-NAME                                      --------> Stored procedure execution call

*/
---------------------------------------------------------------------------------------------------------------------------------------------


																								--TASK - 1


--STEP-1 : WRITE A QUERY, FOR US CUSTOMERS TO FIND THE TOTAL NUMBERS OF CUSTOMERS AND THE AVERAGE SCORE

--use SalesDB

--select
--count(*) TotalCustomers,
--avg(Score) avgScore
--from Sales.Customers
----where Country = 'USA'


--STEP-2 : TURNING THE QUERY INTO STORED PROCEDURE

--Create Procedure GetCustomerSummary AS
--BEGIN
--	select 
--	count(*) TotalCustomers,
--	avg(Score) avgScore
--	from Sales.Customers
--	where Country = 'USA'
--END


--STEP-3 : EXECUTE THE STORED PROCEDURE

--exec GetCustomerSummary

--------------------------------------------------------------------------------------------------------------------------------------------


																						--STORED PROCEDURE PARAMETER


--1. PARAMETER ------> Placeholder used to pass value as input from the caller to the procedure, allowing dynamic data to be processed

--2. We won't use different procedure with different values but the same logics rather we provide the parameters that will allow to change			values dynamically.


																											--TASK-2


--FOR GERMAN CUSTOMERS FIND THE TOTAL NUMBER OF CUSTOMERS AND FIND THE AVERAGE SCORE.

--create Procedure GetCustomerSummaryGermany AS 
--BEGIN
--	select
--	count(*) TotalCustomers,
--	avg(Score) avgScore
--	from Sales.Customers
--	where Country = 'Germany'
--END

--exec GetCustomerSummaryGermany

------------------------------------------------------------------------------------------------------------------------------------------


																								--AVOID REPETITION
																								--USE PARAMETER


--1. If you notice repeated code in your project, its a sign that your code can be improved.
--2. At the above example, only the country was changed but whole logic was same and repeated. The data was static 
--3. STEPS:
		--1. Define the parameter
		--2. Use the parameter


--ALTER PROCEDURE GetCustomerSummary @Country nvarchar(50)
--AS
--BEGIN
--	select
--	Count(*) TotalCustomers,
--	avg(Score) AvgScore
--	from Sales.Customers
--	where Country = @Country
--END

--exec GetCustomerSummary @Country = 'Germany'
--exec GetCustomerSummary @Country = 'USA'

--------------------------------------------------------------------------------------------------------------------------------------------


																				--DROPPING THE PROCEDURE

--DROP Procedure GetCustomerSummaryGermany

---------------------------------------------------------------------------------------------------------------------------------------------


																						--DEFAULT VALUES


--1. If no value is given in the parameter then the default value will be provided to the procedure to execute
--2. You dont have to write code again and again its just for learning process


--ALTER PROCEDURE GetCustomerSummary @Country nvarchar(50) = 'USA'
--AS
--BEGIN
--	select
--	count(*) TotalCustomers,
--	avg(Score) AvgScore
--	from Sales.Customers
--	where Country = @Country
--END

--exec GetCustomerSummary @Country = 'Germany'
--exec GetCustomerSummary 

---------------------------------------------------------------------------------------------------------------------------------------------



																									 --STORED PROCEDURE
																									--MULTIPLE STATEMENT


--FIND THE TOTAL NUMBER OF ORDERS AND TOTAL SALES

--use SalesDB

--ALTER PROCEDURE GetCustomerSummary @Country nvarchar(50) = 'USA'
--AS
--BEGIN
--	select
--	count(*) TotalCustomers,
--	avg(Score) AvgScore
--	from Sales.Customers
--	where Country = @Country;


--	--Find the total number of Orders and Total Sales
--	select
--	count(*) TotalOrders,
--	sum(Sales) TotalSales
--	from Sales.Orders o
--	join Sales.Customers c
--	on c.CustomerID = o.CustomerID
--	where Country = @Country
--END


----Execute the stored procedure
--EXEC GetCustomerSummary
--EXEC GetCustomerSummary @Country = 'Germany'

--------------------------------------------------------------------------------------------------------------------------------------------



																								--STORED PROCEDURE 
																										--VARIABLES


--1. VARIABLE ----> Placeholder used to store values to be used later in the procedure. It store values inside the memory and can be reused									 it everywhere you want 

--2. PARAMETER ------> 1. Parameters pass values into a stored procedure or return values back to the caller. It is an input from one of the											  executing the stored procedure 
												 --2. Variables temporarily store and manipulate data during its execution.

--------------------------------------------------------------------------------------------------------------------------------------------


																											--TASK-3


--GENERATE A REPORT LIKE THIS::::::::
--TOTAL CUSTOMERS FROM GERMANY: 2
--AVERAGE SCORE FROM GERMANY: 425


--ALTER PROCEDURE GetCustomerSummary @Country nvarchar(50) = 'USA'
--AS
--BEGIN
--	--DECALARING VARIABLES 
--	DECLARE @TotalCustomers INT, @AvgScore FLOAT;

--	select 
--	--count(*) TotalCustomers,
--	--avg(Score) AvgScore
--	@TotalCustomers = count(*),   -------------> Now it will assign values
--	@AvgScore = avg(Score)
--	from Sales.Customers
--	where Country = @Country;

--	--this is totally static value which is never going to change even if the data is changed
--	PRINT 'Total Customer from Germany: 2'
--	PRINT 'Average Score from Germany: 425'

--	--DYNAMIC VALUE
--	PRINT 'Total Customers from ' + @Country + ' : ' + CAST(@TotalCustomers AS nvarchar);
--	PRINT 'Average Score from ' + @Country + ' : ' + CAST(@AvgScore AS nvarchar);

--	select
--	Count(*) TotalOrders,
--	sum(Sales) TotalSales
--	from Sales.Orders as o
--	join Sales.Customers as c
--	on c.CustomerID = o.CustomerID
--	where Country = @Country
--END

--exec GetCustomerSummary 
--exec GetCustomerSummary @Country = 'Germany'

-------------------------------------------------------------------------------------------------------------------------------------------


																									--STORED PROCEDURE
																										--CONTROL FLOW
																												--IF - ELSE


--ALTER PROCEDURE GetCustomerSummary @Country nvarchar(50) = 'USA'
--AS
--BEGIN
--	DECLARE @AvgScore Float, @TotalCustomers INT;

--	--prepare and cleanup data
--	--(check whether there are nulls inside the scores)

--	IF EXISTS ( select 1 from Sales.Customers where Score is null and country = @Country)
--	BEGIN
--		Print ('Updating Null Scores to 0');
--		UPDATE Sales.Customers
--		set Score = 0
--		where Score is null and Country = @Country;
--	END
--	ELSE
--	BEGIN
--		Print('No Null Scores Found')
--	END;


--	--GENERATING REPORTS
--	select
--	@TotalCustomers = Count(*),
--	@AvgScore = Avg(Score)
--	from Sales.Customers
--	where Country = @Country;

--	print 'Total Score from ' + @Country + ' : ' + Cast(@TotalCustomers as nvarchar);
--	print 'Average Score from ' + @Country + ' : ' + Cast(@AvgScore as nvarchar);

--	select
--	count(*) TotalOrders,
--	sum(Sales) TotalSales
--	from Sales.Orders as o
--	join Sales.Customers as c
--	on c.CustomerID = o.CustomerID
--	where Country = @Country
--END
--GO
--exec GetCustomerSummary
--exec GetCustomerSummary @Country = 'Germany'

--select * from Sales.Customers

-------------------------------------------------------------------------------------------------------------------------------------------


																								--STORED PROCEDURE
																									--ERROR HANDLING
																										--TRY - CATCH


--SYNTAX ------------> 

--BEGIN TRY
--	SQL Statements that might cause an error
--END TRY

--BEGIN CATCH
--	SQL Statements to handle error
--END CATCH



--ALTER PROCEDURE GetCustomerSummary @Country nvarchar(50) = 'USA'
--AS
--BEGIN
	
--	--Try Catch block
--	BEGIN TRY
--		Declare @TotalCustomers INT, @AvgScore FLOAT

--		--========================
--		--Prepare and cleanup Data
--		--=========================
--		IF EXISTS (select 1 from Sales.Customers where Score is null and Country = @Country)
--		BEGIN
--			Print('Updating Null Scores to 0')
--			Update Sales.Customers
--			set Score = 0
--			where Score is null and Country = @Country
--		END

--		ELSE
--		BEGIN
--			Print('No Null Score Found');
--		END

--		--============================
--		--Generating Summary Reports
--		--============================
--		--Calculate total customers and Average score for specific country
--		select
--		@TotalCustomers = Count(*),
--		@AvgScore = avg(Score)
--		from Sales.Customers
--		where Country = @Country;

--		Print 'Total Customers from ' + @Country + ' : ' + cast(@TotalCustomers as nvarchar);
--		Print 'Avg Sales from '  + @Country + ' : ' + cast(@AvgScore as nvarchar);

--		--Calculate total number of orders and sales for specific country
--		select
--		count(*) TotalOrders,
--		sum(Sales) TotalSales,
--		1/0
--		from Sales.Orders o
--		join Sales.Customers c
--		on c.CustomerID = o.CustomerID
--		where Country = @Country
--	END TRY

--	--=========================
--	--ERROR HANDLING
--	--=========================
--	BEGIN CATCH
--		Print('An Error Occured');
--		Print('Error Message: ' + Error_Message());
--		Print('Error Number: ' + Cast(Error_Number() as nvarchar));
--		Print('Error Line: ' + Cast(Error_Line() as nvarchar));
--		Print('Error Procedure: ' + Error_Procedure());
--	END CATCH
--END
--Go
--Exec GetCustomerSummary
--Exec GetCustomerSummary @Country = 'Germany'

----------------------------------------------------------------------------------------------------------------------------------------------


																										
																								--STORED PROCEDURE
																											--STYLING

--1. This means organizing store procedures

--TIPS:
--1. Use tabs inside begin and end blocks
--2. Include comments to explain the purpose of each section.




