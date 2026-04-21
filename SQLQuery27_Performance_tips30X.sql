																									

																									--30 X PERFORMANCE TIPS


--1. For small-medium tables, the query optimizer may react similarly to different query style



																									      --GOLDEN RULE

--1. Always check the wxecution plan to confirm performance improvements when optimizing your query
--2. If there is no improvement then just focus on readability

use SalesDB;

-------------------------------------------------------------------------------------------------------------------------------------------


																											--BEST PRACTICES
																											--FETCHING DATA 

--=================================
--TIP 1: Select Only what you need 
--=================================

--Bad Practice
select * from Sales.Customers

--Good Practice
select CustomerID, FirstName, LastName from Sales.Customers


--==============================================
--TIP 2: Avoid unnecessary DISTINCT & ORDER BY
--==============================================

-- Bad Practice
select distinct
	FirstName
from Sales.Customers
Order by FirstName

--Good Practice
select FirstName
from Sales.Customers


--=========================================
--TIP 3: For Exploration Purpose , Limit Rows!
--=========================================

-- Bad Practice
select
	OrderID,
	Sales
from Sales.Orders

--Good Practice
select TOP 10
	OrderID,
	Sales
from Sales.Orders

-------------------------------------------------------------------------------------------------------------------------------------------


																													--BEST PRACTICES
																													--FILTERING DATA


--==================================================================
--TIP 4: Create nonclustered Index on frequently used columns in where clause
--==================================================================

select * from Sales.Orders where OrderStatus = 'Delivered'

--Create nonclustered index idx_Orders_OrderStatus on Sales.Orders(OrderStatus)


--===================================================
--TIP 5: Avoid applying function to columns in WHERE clauses
--===================================================

--1. Functions on columns can block index usage

--Bad Practice
select * from Sales.Orders
where Lower(OrderStatus) = 'delivered'

--Good Practice
select * from Sales.Orders
Where OrderStatus  = 'Delivered'


--====================================================
--TIP 5: Avoid applying functions to column in WHERE clause
--====================================================

--Bad Practice
select * 
from Sales.Customers
where substring(FirstName, 1, 1) = 'A'

--Good Practice
select *
from Sales.Customers
where FirstName like 'A%'


--====================================================
--TIP 5: Avoid applying functions to column in WHERE clause
--====================================================

--Bad Practice
select *
from Sales.Orders
where Year(OrderDate) = 2025

--Good Practice
select *
from Sales.Orders
where OrderDate between '2025-01-01' and '2025-12-31'

--https://www.youtube.com/watch?v=ENTFXx5XLRY&list=PLyX_50Z72L2wEpyZgGo0fD3Glvs6FeFSJ&index=24
--https://www.youtube.com/watch?v=52wSf-OHlLA&list=PLpOYaWcHaja7KrjeRQ9b-a02VQo1n9NbU&index=7


----================================================
--TIP 6: Avoid Leading wildcards as they prevent index usage
--==================================================

--Bad Practice
select *
from Sales.Customers
where LastName like '%Gold%'

--Good Practice
select *
from Sales.Customers
where LastName like 'Gold%'


--================================
--TIP 7: Use IN instead of Multiple OR
--================================

--Bad Practice
select * 
from Sales.Orders 
where CustomerID = 1 OR CustomerID = 2 OR CustomerID =3

--Good Practice
select *
from Sales.Orders 
where CustomerID in (1,2,3)


--------------------------------------------------------------------------------------------------------------------------------------------


																													--BEST PRACTICES
																													 --JOINING DATA


--==============================================================
--TIP 8: Understand the speed of Joins & use INNER JOIN when possible
--==============================================================

--Best Performance
select c.FirstName, o.OrderID from Sales.Customers c inner join Sales.Orders o on c.CustomerID = o.CustomerID

--Slightly Slower Performance
select c.FirstName, o.OrderID from Sales.Customers c right join Sales.Orders o on c.CustomerID = o.CustomerID
select c.FirstName, o.OrderID from Sales.Customers c left join Sales.Orders o on c.CustomerID = o.CustomerID

--Worst Performance	
select c.FirstName, o.OrderID from Sales.Customers c full outer join Sales.Orders o on c.CustomerID = o.CustomerID


--=============================================================
--TIP 9: Use Explicit join (ANSI) Instead of Implicit join (non-ANSI join)
--=============================================================

--Bad Practice
select o.OrderID, c.FirstName
from Sales.Customers c, Sales.Orders o
where c.CustomerID = o.OrderID

--Good Practice
select o.OrderID, c.FirstName
from Sales.Customers c
inner join Sales.Orders o
on c.CustomerID = o.CustomerID


--======================================================
--TIP 10: Make sure to index the columns used in the ON clause
--======================================================

--Note --> ensure that the columns used in the ON clause are indexed

select 
c.FirstName, 
o.OrderID
from Sales.Orders o
inner join Sales.Customers c
on c.CustomerID = o.CustomerID

Create nonclustered index idx_Orders_CustomerID on Sales.Orders (CustomerID)


--====================================
----TIP 11: Filter before joining (Big Tables)
--====================================

--Filter After join (WHERE)
select c.FirstName, o.OrderID
from Sales.Customers c
inner join Sales.Orders o
on c.CustomerID = o.CustomerID
where o.OrderStatus = 'Delivered'


--Filter During join (ON)
select c.FirstName, o.OrderID
from Sales.Customers c
inner join Sales.Orders o
on c.CustomerID = o.CustomerID
and o.OrderStatus = 'Delivered'


--Filter Before join (SUBQUERY)
select c.FirstName, o.OrderID
from Sales.Customers c
inner join (Select OrderID, CustomerID from Sales.Orders where OrderStatus = 'Delivered') o
on c.CustomerID = o.CustomerID


/* ==============================================================================
   Tip 12: Aggregate Before Joining (Big Tables)
===============================================================================*/

-- Best Practice For Small-Medium Tables
-- Grouping and Joining
SELECT c.CustomerID, c.FirstName, COUNT(o.OrderID) AS OrderCount
FROM Sales.Customers AS c
INNER JOIN Sales.Orders AS o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FirstName;

-- Best Practice For Big Tables
-- Pre-aggregated Subquery
SELECT c.CustomerID, c.FirstName, o.OrderCount
FROM Sales.Customers AS c
INNER JOIN (
    SELECT CustomerID, COUNT(OrderID) AS OrderCount
    FROM Sales.Orders
    GROUP BY CustomerID
) AS o
    ON c.CustomerID = o.CustomerID;

-- Bad Practice
-- Correlated Subquery
SELECT 
    c.CustomerID, 
    c.FirstName,
    (SELECT COUNT(o.OrderID)
     FROM Sales.Orders AS o
     WHERE o.CustomerID = c.CustomerID) AS OrderCount
FROM Sales.Customers AS c;

/* ==============================================================================
   Tip 13: Use Union Instead of OR in Joins
===============================================================================*/

-- Bad Practice
SELECT o.OrderID, c.FirstName
FROM Sales.Customers AS c
INNER JOIN Sales.Orders AS o
    ON c.CustomerID = o.CustomerID
    OR c.CustomerID = o.SalesPersonID;

-- Best Practice
SELECT o.OrderID, c.FirstName
FROM Sales.Customers AS c
INNER JOIN Sales.Orders AS o
    ON c.CustomerID = o.CustomerID
UNION
SELECT o.OrderID, c.FirstName
FROM Sales.Customers AS c
INNER JOIN Sales.Orders AS o
    ON c.CustomerID = o.SalesPersonID;

/* ==============================================================================
   Tip 14: Check for Nested Loops and Use SQL HINTS
===============================================================================*/

SELECT o.OrderID, c.FirstName
FROM Sales.Customers c
INNER JOIN Sales.Orders o 
ON c.CustomerID = o.CustomerID

-- Good Practice for Having Big Table & Small Table
SELECT o.OrderID, c.FirstName
FROM Sales.Customers AS c
INNER JOIN Sales.Orders AS o
    ON c.CustomerID = o.CustomerID
OPTION (HASH JOIN);

-- ################################################################
-- #                           UNION                              #
-- ################################################################

/* ==============================================================================
   Tip 15: Use UNION ALL instead of using UNION | duplicates are acceptable
===============================================================================*/

-- Bad Practice
SELECT CustomerID FROM Sales.Orders
UNION
SELECT CustomerID FROM Sales.OrdersArchive 

-- Best Practice
SELECT CustomerID FROM Sales.Orders
UNION ALL
SELECT CustomerID FROM Sales.OrdersArchive 

/* =======================================================================================
   Tip 16: Use UNION ALL + Distinct instead of using UNION | duplicates are not acceptable
========================================================================================*/

-- Bad Practice
SELECT CustomerID FROM Sales.Orders
UNION
SELECT CustomerID FROM Sales.OrdersArchive 

-- Best Practice
SELECT DISTINCT CustomerID
FROM (
    SELECT CustomerID FROM Sales.Orders
    UNION ALL
    SELECT CustomerID FROM Sales.OrdersArchive
) AS CombinedData


-- ##########################################################
-- #                     AGGREGATIONS                       #
-- ##########################################################

/* ==============================================================================
   Tip 17: Use Columnstore Index for Aggregations on Large Table
===============================================================================*/

SELECT CustomerID, COUNT(OrderID) AS OrderCount
FROM Sales.Orders 
GROUP BY CustomerID

CREATE CLUSTERED COLUMNSTORE INDEX Idx_Orders_Columnstore ON Sales.Orders

/* ==============================================================================
   Tip 18: Pre-Aggregate Data and store it in new Table for Reporting
===============================================================================*/

SELECT MONTH(OrderDate) OrderYear, SUM(Sales) AS TotalSales
INTO Sales.SalesSummary
FROM Sales.Orders
GROUP BY MONTH(OrderDate)

SELECT OrderYear, TotalSales FROM Sales.SalesSummary


-- ##############################################################
-- #                       SUBQUERIES, CTE                      #
-- ##############################################################

/* ==============================================================================
   Tip 19: JOIN vs EXISTS vs IN (Avoid using IN)
===============================================================================*/

-- JOIN (Best Practice: If the Performance equals to EXISTS)
SELECT o.OrderID, o.Sales
FROM Sales.Orders AS o
INNER JOIN Sales.Customers AS c
    ON o.CustomerID = c.CustomerID
WHERE c.Country = 'USA';

-- EXISTS (Best Practice: Use it for Large Tables)
SELECT o.OrderID, o.Sales
FROM Sales.Orders AS o
WHERE EXISTS (
    SELECT 1
    FROM Sales.Customers AS c
    WHERE c.CustomerID = o.CustomerID
      AND c.Country = 'USA'
);

-- IN (Bad Practice)
SELECT o.OrderID, o.Sales
FROM Sales.Orders AS o
WHERE o.CustomerID IN (
    SELECT CustomerID
    FROM Sales.Customers
    WHERE Country = 'USA'
);

/* ==============================================================================
   Tip 20: Avoid Redundant Logic in Your Query
===============================================================================*/

-- Bad Practice
SELECT EmployeeID, FirstName, 'Above Average' AS Status
FROM Sales.Employees
WHERE Salary > (SELECT AVG(Salary) FROM Sales.Employees)
UNION ALL
SELECT EmployeeID, FirstName, 'Below Average' AS Status
FROM Sales.Employees
WHERE Salary < (SELECT AVG(Salary) FROM Sales.Employees);

-- Good Practice
SELECT 
    EmployeeID, 
    FirstName, 
    CASE 
        WHEN Salary > AVG(Salary) OVER () THEN 'Above Average'
        WHEN Salary < AVG(Salary) OVER () THEN 'Below Average'
        ELSE 'Average'
    END AS Status
FROM Sales.Employees;

-- ##############################################################
-- #                             DDL                            #
-- ##############################################################
/*
=============================================================================
Tip 21: Avoid VARCHAR Data Type If Possible
=============================================================================
Tip 22: Avoid Using MAX or Overly Large Lengths
=============================================================================
Tip 23: Use NOT NULL If possible 
=============================================================================
Tip 24: Make sure all tables have a CLUSTERED PRIMARY KEY
=============================================================================
Tip 25: Creeate Nonclustered Index on Foreign Key if they are frequently used
=============================================================================
*/
-- Bad Practice 
CREATE TABLE CustomersInfo (
    CustomerID INT,
    FirstName VARCHAR(MAX),
    LastName TEXT,
    Country VARCHAR(255),
    TotalPurchases FLOAT, 
    Score VARCHAR(255),
    BirthDate VARCHAR(255),
    EmployeeID INT,
    CONSTRAINT FK_Bad_Customers_EmployeeID FOREIGN KEY (EmployeeID)
        REFERENCES Sales.Employees(EmployeeID)
);

-- Good Practice Practice 
CREATE TABLE CustomersInfo (
    CustomerID INT PRIMARY KEY CLUSTERED,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Country VARCHAR(50) NOT NULL,
    TotalPurchases FLOAT,
    Score INT,
    BirthDate DATE,
    EmployeeID INT,
    CONSTRAINT FK_CustomersInfo_EmployeeID FOREIGN KEY (EmployeeID)
        REFERENCES Sales.Employees(EmployeeID)
);
CREATE NONCLUSTERED INDEX IX_CustomersInfo_EmployeeID
ON CustomersInfo(EmployeeID);

-- ##############################################################
-- #                        INDEXING                            #
-- ##############################################################
/*
=================================================================================================================================
Tip 26: Avoid Over Indexing, as it can slow down insert, update, and delete operations
=================================================================================================================================
Tip 27: Regularly review and drop unused indexes to save space and improve write performance
=================================================================================================================================
Tip 28: Update table statistics weekly to ensure the query optimizer has the most up-to-date information
=================================================================================================================================
Tip 29: Reorganize and rebuild fragmented indexes weekly to maintain query performance.
=================================================================================================================================
Tip 30: For large tables (e.g., fact tables), partition the data and then apply a columnstore index for best performance results
=================================================================================================================================
*/
