

																							--TRIGGERS


--1. Special stored procedure (Set of statements) that automatically runs in response to a specific event on a table or view. 

--------------------------------------------------------------------------------------------------------------------------------------------


																							--TRIGGER TYPES


--%%%%  TRIGGER TYPES : 3  %%%%

--1. DML TRIGGERS : Insert, Update, Delete
			--1. AFTER (runs after event)
			--2. INSTEAD OF ( runs during event)

--2. DDL TRIGGERS : Create, Alter, Drop

--3. LOGGON 

-------------------------------------------------------------------------------------------------------------------------------------------


																										
																								--TRIGGER USE CASE
																										--LOGGING


--1. Maintaing the audit logs
--------------------------------------------------------------------------------------------------------------------------------------------\


																									--TRIGGER SYNTAX


--CREATE TRIGGER TriggerName ON TableName
--AFTER INSERT, UPDATE, DELETE                     ----------> When this trigger going to happen
--AS
--BEGIN
--	--SQL statements to go there												 ----------> What is going to happen
--END

--------------------------------------------------------------------------------------------------------------------------------------------



																								--LETS CREATE TRIGGERS
																								--REFRENCE 23_Triggers_demo


--Creating log table 

--CREATE TABLE Sales.EmployeeLogs (
--	LogID int identity(1,1) Primary key,
--	EmployeeID Int,
--	LogMessage varchar(255),
--	LogDate Date
--)


select * from Sales.EmployeeLogs

--Insert into Sales.Employees
--values 
--(6, 'Maria', 'Doe', 'HR', '1988-01-12', 'F', 80000, 3)


--hindi cartoon dd national playlist