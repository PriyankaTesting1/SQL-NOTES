

																											--ADVANCED SQL
																													--VIEWS


--1. DATABASE SERVER ------> Stores, manages and provide access to databases for users or applications

--2. DATABASE ------> Collection of information that is stored	in a structured way

--3. SCHEMA -------> Logical layer that groups (Foreg, views and tables) related objects together.

--4. TABLES -------> A place where data is stored and organized into rows and columns

--5. VIEW ---------> It is a virtual table that shows data wihtout storing it physically 

--6. DDL -------> Data defination language , A set of commands that allows us to define and manage the structure.

------------------------------------------------------------------------------------------------------------------------------------------
/*

																											--DATABASE STRUCTURE



																																SQL SERVER
																																			|
																					-------------------------------------------------------------
																					|																											|
																			DATABASE																					 DATABASE
																					|
													--------------------------------------
													|																	|
											SCHEMA												  SCHEMA
											    |
				       -------------------------
							 |                     |
						TABLE								VIEW
						  |											|
					--------------        -------------
					|						|       |						|
		COLUMNS				KEY     COL				KEY
		     |
	   ------------------
	   |								|
	NAME        DATATYPE

*/
-----------------------------------------------------------------------------------------------------------------------------------------

--select * from sys.schemas
--create schema JustInfo
--drop schema JustInfo


																											--DATABASE
																							--3 LEVELS OF ARCHITECTURE



--3. VIEW LEVEL (EXTERNAL LAYER)

			--# VIEW-1---------VIEW-2------------VIEW-3
					--|							|									|
		 --BUSINESS     POWER BI				END USERS
		 --ANALYST

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

--2. LOGICAL LAYER (CONCEPTUAL LAYER)
				--# RESPONSIBILITIES ----------------> App Developer	(Data Engineer)
						--1. tables
						--2. Logs
						--3. Views
						--4. Indexes
						--5. Procedures
						--6. Functions

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

--1. PHYSICAL LEVEL	(INTERVAL LEVEL)
				--# RESPONSIBILITIES ----------------> Database administrator (DBA)
						--1. data files
						--2. Partitions
						--3. Logs
						--4. Catalog
						--5. Blocks
						--6. Caches


--1. ABSTRACTION LEVEL 
		--1. From Bottom to Top (Low to High)
				--1. Physical layer has highest complexity but lowest abstraction.
				--2. View level has highest abstraction


--USER (VIEW LEVEL)
--   ↓
--DEVELOPER (LOGICAL LEVEL)
--   ↓
--DBA (PHYSICAL LEVEL)


--😄 Ek mast real-life analogy
--Socho car 🚗:
--Physical Level → Engine, wiring, mechanics
--Logical Level → Design (brake, steering system)
--View Level → Driver steering pakad ke drive kar raha
--👉 Driver ko engine ka kuch nahi pata 😄
------------------------------------------------------------------------------------------------------------------------------------------



																										--WHAT IS 
																										--VIEW?


--1. Virtual table based on the result set of a query, without storing the data in the database
--2. Views are persisted SQL queries in the database

------------------------------------------------------------------------------------------------------------------------------------------



																										--TABLES VS VIEWS


--1. VIEW ----> No persistance
--1. TABLE ----> Persisted data

--2. VIEW -----> Easy to maintain
--2. TABLE ----> Hard to maintain

--3. VIEW -----> Slow response
--3. TABLE ----> Fast response

--4. VIEW -----> Read only
--4. TABLE ----> Read/ write 

------------------------------------------------------------------------------------------------------------------------------------------

 

																									--#1. USE CASE
																			--CENTRAL COMPLEX QUERY LANGUAGE



--1. CENTRAL QUERY LOGIC ----> Store central, complex query logic in the database for access by multiple queries, reducing project complexity

--2. Socho tum ek company project pe kaam kar rahe ho jahan har department ko employees ka salary report chahiye. Agar har department ke liye alag-alag query likh do, toh project bahut complex aur messy ho jaayega. “Ek baar complex query database mein store kar do, phir multiple queries ya users usko access kar sake, bina har baar logic repeat kiye.”


--3.
--CREATE VIEW HighSalaryEmployees AS
--SELECT EmployeeID, Name, Department, Salary
--FROM Employees
--WHERE Salary > 60000;


--4. 
--Ab multiple queries ya reports easily access kar sakte hain:
--Marketing Report:
--SELECT * FROM HighSalaryEmployees
--WHERE Department = 'Marketing';
--Sales Report:
--SELECT * FROM HighSalaryEmployees
--WHERE Department = 'Sales';

--👉 Har department ne complex salary filter repeat nahi kiya
--👉 Logic centralize ho gaya
--👉 Project simple aur maintainable ban gaya

--🔹 Key Points
--Centralized → Complex query ek jagah store
--Reusable → Multiple queries/report isko use kar sakti hain
--Maintainable → Agar filter change karna ho (salary > 70000), sirf view update karo, sab queries automatically updated ho jaati hain
------------------------------------------------------------------------------------------------------------------------------------------



																									--VIEW  VS CTE
/*
1. VIEWS ----> Reduce rendundancy in multi queries
	 CTE  -----> Reduce rendundancy in one query

			🔹 1. Redundancy (Dohrav) Reduce Karna
						View → Agar tumhare paas multiple queries hain jo same complex logic use karti hain, toh View ek hi jagah store kar do aur har query use kar sakti hai.
						CTE → Agar ek single query ke andar bar-bar same logic lag raha hai, toh CTE temporary table jaise kaam karta hai aur ek query ke andar reuse ho sakta hai.


2. VIEWS ----> Reduce reusability in multi queries
	 CTE  -----> Improve reusability in 1 query


3. VIEWS ----> Persisted logic
	 CTE  -----> Temporary logic on the fly

				🔹 3. Persistence
						View → Database me save hota hai, jab tak drop nahi karoge, exist karta hai → persisted logic
						CTE → Temporary, query khatam hote hi delete → on-the-fly logic


4. VIEWS ----> Need to maintain -CREATE/DROP
	 CTE  -----> No maintainence  -Auto Cleanup

				🔹 4. Maintenance
						View → Agar structure change ho toh create/drop karna padta hai → maintain karna hota hai
						CTE → Query ke end me auto cleanup, maintain karne ki zarurat nahi
*/
------------------------------------------------------------------------------------------------------------------------------------------



																							        --SQL VIEWS
																							--CREATE / UPDATE / DROP

/*
SYNTAX: ===>

					CREATE VIEW View_name as                ----------> DDL COMMAND
					(		
						select..
						from..                                   ----------> QUERY
						where..
					)
*/

-----------------------------------------------------------------------------------------------------------------------------------------


																										--TASK -1 


--FIND THE RUNNING TOTAL OF SALES FOR EACH MONTH

--1. But with CTE it is only available to the scope of the query in which it is getting executed

use SalesDB;

--select * from Sales.Orders


--;With CTE_Monthly_Summary as (
--	select
--	Datetrunc(month, OrderDate) OrderMonth,
--	sum(Sales) TotalSales
--	from Sales.Orders
--	group by Datetrunc(month, OrderDate)
--)
--select
--OrderMonth,
--TotalSales,
--sum(TotalSales) over(Order by OrderMonth) as RunningTotal
--from CTE_Monthly_Summary



																					--MAKING IT LITTLE BIGGER

--select
--OrderID,
--datetrunc(Month, OrderDate) OrderMonth,
--sum(quantity) over(Partition by datetrunc(Month, OrderDate)) Quantity
--from Sales.Orders


--;with CTE_Monthly_summary as (
--	select
--	datetrunc(Month, OrderDate) OrderMonth,
--	sum(Sales) TotalSales,
--	count(OrderID) TotalOrders,
--	sum(quantity) TotalQuantities
--	from Sales.Orders
--	group by datetrunc(Month,OrderDate)
--)
--select
--OrderMonth,
--TotalSales,
--sum(TotalSales) over(Order by OrderMonth) as RunningTotal
--from CTE_Monthly_summary



																		--USING THIS VIEW WHICH IS MADE EXTERNALLY
 
--select
--*
--from V_Monthly_Summary


																						--CODE GETS BETTER

--1. IF A TABLE OF VIEW IS CREATED WITHOUT SPECIFYING A SCHEMA, IT DEFAULTS TO DBO

--2. we dont want it to be in the defaults, so for that we need to specify the schema name in the DDL (check file	20_VIEW_SEPRATE_LOGIC)

--select
--*
--from V_Monthly_Summary


--select
--OrderMonth,
--TotalSales,
--TotalOrders,
--TotalQuantities,
--sum(TotalSales) over(order by OrderMonth) RunningTotal
--from V_Monthly_Summary



--select
--OrderMonth,
--TotalSales,
--TotalOrders,
--TotalQuantities,
--sum(TotalSales) over(order by OrderMonth) RunningTotal
--from Sales.V_Monthly_Summary

------------------------------------------------------------------------------------------------------------------------------------------


																									--HOW TO DELETE 
																											--A VIEW


--1. Create a new view using the query and then try to delete it , this is how we are going to delete the view

--DROP	VIEW V_New_Testing_View

------------------------------------------------------------------------------------------------------------------------------------------


																										
																								--HOW TO CHANGE LOGIC /UPDATE
																										   --INSIDE OUR VIEW


--1. If we try to change the view we already made then a warning will be shown, that the view is already existed , SO sql will not replace the stuff 

--2. We can add one condition here that is ---> OR REPLACE
		--1. It tells the database create this view or if it is already exists then replace it with updated script ❌👎❌❌

		--2. This cannot be done in SQL as it is more complicated so we need to first drop the table and then create it with updated script we		want to get executed to get new view. ✔️


--::::::::;FOR EXAMPLE::::::::


--CREATE VIEW Sales.Testing_View as(
--	select
--	OrderID,
--	datetrunc(Month, OrderDate) OrderMonth,
--	sum(Sales) over(Partition by datetrunc(month,OrderDate) Order by OrderDate) SalesInMonths
--	from Sales.Orders
--)


--DROP VIEW Sales.Testing_View

-----------------------------------------------------------------------------------------------------------------------------------------


																											--T-SQL
																									--TRANSACT-SQL


--1. Transact SQL is an extension of SQL that adds Programming features (REFRENCE 20_VIEW_SEPRATE LOGIC)


--2. If we want to update our view in one go then wen have To use TSQL
			--1. OBJECT_ID --->is not null then drop VIEW
			--2. GO ----> execure the code below it regenerate the new updated view

------------------------------------------------------------------------------------------------------------------------------------------



																								--HOW DATABASE EXECUTES
																													--VIEWS


--1.	 Jab aap ek view create karte hain, database mein SQL QUERY save ho jaati aur sath mei uska METADATA hai jo view define karta hai.

--2. Jab aap view ko query karte hain (e.g., SELECT * FROM SalesSummary), database ko pata chalta hai ki aap view ko access kar rahe				hain.

--3. Database view ke definition ko substitute karta hai apne original SQL query se.																											  "Substitute View Query" ka matlab hai ki jab aap ek view ko query karte hain, database view ke definition ko apne original SQL query se replace kar leta hai aur us query ko directly execute karta hai.

			--🔸 Step 3: Substitute (sabse important 🔥)
			--👉 Database internally ye karta hai:
			--SELECT ProductID, SUM(Sales)
			--FROM Orders
			--GROUP BY ProductID;
			--👉 Matlab:
			--View ka naam hata ke uski original query laga deta hai


--4. Database engine ab view ke underlying query ko execute karta hai.

--5. Execution ke baad, result set ko return kiya jaata hai, jisme ProductID aur TotalSales hota hai.

--6. View khud data ko store nahi karta; yeh dynamic hota hai.
			--1. Har baar query hone par, yeh fresh data fetch karta hai jo on-the-fly execute hota hai.

--------------------------------------------------------------------------------------------------------------------------------------------

																						
																								 --2. USE CASE
																							--HIDE COMPLEXITY


--1. Views can be used to hide the complexity of database tables and offer users more friendly and easy to consume objects


/*
Chalo isko ek **simple story + real-life example + SQL context** mein samajhte hain 😄
--

Socho tum ek company mein kaam kar rahe ho aur database mein bahut saare tables hain — jaise `Employees`, `Orders`, `Departments`, `Salaries` etc. Ab problem ye hai ki agar kisi **end user ya business analyst** ko data chahiye, toh usko har baar **complex joins, filters aur calculations** likhne padenge. Ye kaafi confusing aur error-prone ho sakta hai.

Yahin par **View ka use case #2 – “Hide Complexity”** kaam aata hai.

---

### 🔹 Story samjho

Socho tum ek restaurant mein ho 🍽️

* Kitchen ke andar bahut complex process chal raha hai (cutting, cooking, mixing)
* Lekin customer ko sirf **final dish** milti hai

👉 Customer ko process nahi pata, sirf result milta hai

👉 Same tarah:

* **Tables = kitchen**
* **Complex query = cooking process**
* **View = final dish (simple output)**

---

### 🔹 SQL Example

Maan lo tumhe employee ka data chahiye with department name:

```sql id="vex1"
SELECT 
    e.EmployeeID,
    e.Name,
    d.DepartmentName
FROM Employees e
JOIN Departments d
ON e.DepartmentID = d.DepartmentID;
```

👉 Ye thoda complex ho gaya beginner ke liye

---

### 🔹 View bana ke simplify karo

```sql id="vex2"
CREATE VIEW EmployeeDetails AS
SELECT 
    e.EmployeeID,
    e.Name,
    d.DepartmentName
FROM Employees e
JOIN Departments d
ON e.DepartmentID = d.DepartmentID;
```

---

### 🔹 Ab user simple query likhega:

```sql id="vex3"
SELECT * FROM EmployeeDetails;
```

👉 Bas!
👉 No join, no complexity

---

### 🔹 Benefits

1. User ko complex joins nahi likhne padte
2. Clean aur readable output milta hai
3. Errors kam hote hain
4. Non-technical users bhi easily use kar sakte hain

---

## 🎯 Ekdum simple line

> **View complex queries ko hide karke user ko simple aur clean data deta hai.**

---

💡 **Short analogy yaad rakhna:**

> **View = ready-made dish**
> **Table + joins = cooking process**

---

Agar chaho toh main tumhe next use case bhi isi style mein samjha deta hoon — “Security ke liye views kaise use hote hain” 🔥
*/

--------------------------------------------------------------------------------------------------------------------------------------------

																											
																										--TASK-1

--PROVIDE VIEW THAT COMBINES DETAILS FROM ORDERS, PRODUCTS, CUSTOMERS, AND EMPLOYEES

--use SalesDB;

--CREATE VIEW Sales.V_Order_Details AS (
--		select
--		o.OrderID,
--		o.OrderDate,	
--		p.Product,
--		p.	Category,
--		coalesce(c.FirstName, '') + ' ' + Coalesce(c.LastName, '') CustomerName,
--		c.Country CustomerCountry,
--		coalesce(e.FirstName, '') + ' ' + coalesce(e.LastName, '') SalesName,
--		e.Department,
--		o.Sales,
--		o.Quantity
--		from Sales.Orders o
--		left join Sales.Products p
--		on p.ProductID = o.ProductID
--		left join Sales.Customers c
--		on c.CustomerID = o.CustomerID
--		left join Sales.Employees e
--		on e.EmployeeID = o.SalesPersonID
--)


--select
--*
--from Sales.V_Order_Details

--------------------------------------------------------------------------------------------------------------------------------------------


																										--3. USE CASE
																									 --DATA SECURITY

--VIEW USE CASE
--1. Use views to enforce security and protect sensitive data, by hiding columns and/or rows from tables
																										
-------------------------------------------------------------------------------------------------------------------------------------------


																										--SQL TASK-2

--PROVIDE A VIEW FOR THE EU SALES TEAM THAT COMBINES DETAILS FROM ALL TABLES AND EXCULDES DATA RELATED TO THE USA

--CREATE VIEW Sales.V_Order_Details_EU as (
--		select
--		o.OrderID,
--		o.OrderDate,	
--		p.Product,
--		p.	Category,
--		coalesce(c.FirstName, '') + ' ' + Coalesce(c.LastName, '') CustomerName,
--		c.Country CustomerCountry,
--		coalesce(e.FirstName, '') + ' ' + coalesce(e.LastName, '') SalesName,
--		e.Department,
--		o.Sales,
--		o.Quantity
--		from Sales.Orders o
--		left join Sales.Products p
--		on p.ProductID = o.ProductID
--		left join Sales.Customers c
--		on c.CustomerID = o.CustomerID
--		left join Sales.Employees e
--		on e.EmployeeID = o.SalesPersonID
--		where c.Country != 'USA'
--)

--select
--*
--from Sales.V_Order_Details_EU

-----------------------------------------------------------------------------------------------------------------------------------------


																											--4. USE CASE
																								--FLEXIBILITY & DYNAMIC

------------------------------------------------------------------------------------------------------------------------------------------


																												--5.USE CASE
																										--MULTIPLE LANGUAGE


--1. We can use the views in order to provide a translation for our database.

-------------------------------------------------------------------------------------------------------------------------------------------


																										--6. USE CASE
																						--VIRTUAL DATA MARTS IN DWH


--VIEW USE CASE:
	--1. View can be used as datamarts in data warehouse system becaue they provide a flexible and efficient way to present data

	--2. Socho tumhare paas ek global company hai, jisme multiple languages mein data store hota hai. Maan lo tumhare paas product information hai — lekin English, French, aur Spanish mein. Tumhe yeh ensure karna hai ki har user apni preferred language mein data dekh sake, bina code ko har baar update kiye. Views ka use karke, tum yeh language-specific translations provide kar sakte ho, taaki user ko dynamic tarike se data mil sake, based on their language preference.
-------------------------------------------------------------------------------------------------------------------------------------------


																												 --VIEW
																											--SUMMARY
/*

1. Virtual table based on result of query without storing data
2. We use views to persist complex SQL query in the database
3. Views are better than CTE - improves resusability in multiple queries
4. Views are better than tables - flexible and easy to maintain.


USE CASES:-

1. Store Central complex business logic to be resued.
2. Hide complexity by offering friendly views to users.
3. Data security by hiding sensitive rows and columns
4. Flexible and dynamic
5. Offer your Objects in multiple languges
6. Virtual Layers (Data mart) in datawarehouse

*/
