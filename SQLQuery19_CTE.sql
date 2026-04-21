																						
																						
																						--COMMON TABLE EXPRESSION
																												 --CTE


--1. CTE =======> Temporary , named result set (virtual table) that can be used multiple times within your query to simplify and organize	complex	queries.


--2. We cannot use intermediate results for another query its scope just remains to the main query


--3. CTE KA BASIC IDEA ye hai ki aap kisi bhi query ka result temporarily store kar lo ek naam ke saath, aur phir usko main query ke andar use karo. Ye bilkul ek “virtual table” ki tarah behave karta hai, lekin actual database mein store nahi hota. Jab aap WITH keyword use karte ho, tab aap ek CTE define karte ho. Uske andar jo query hoti hai, uska result memory mein temporarily create hota hai, aur phir us result ko aap neeche wali main query mein refer kar sakte ho. Ye process internally SQL engine handle karta hai—developer ko manually temporary table create ya drop nahi karna padta.


--4. AB “TEMPORARY” HONE KA MATLAB SAMAJHNA IMPORTANT HAi. CTE sirf usi query ke execution ke dauran exist karta hai. Jaise hi query run ho kar finish hoti hai, CTE automatically delete ho jaata hai. Iska scope strictly limited hota hai. Isi wajah se hum CTE ko dusri alag query mein use nahi kar sakte. Ye ek tarah ka “one-time use structure” hai jo sirf readability aur organization ke liye hota hai, permanent storage ke liye nahi. 


--5. SUBQUERY KE COMPARISON MEIN ADVANTAGE: Subqueries bhi similar kaam karti hain, lekin jab queries zyada complex ho jaati hain, toh nested subqueries code ko messy aur difficult bana deti hain. CTE is problem ko solve karta hai kyunki aap logic ko alag-alag named blocks mein divide kar sakte ho. Isse readability improve hoti hai aur debugging easy ho jaati hai.


--6. REUSABILITY WITHIN SAME QUERY: Agar aapko ek hi logic ko query ke andar multiple baar use karna ho, toh CTE bahut helpful hota hai. Aap ek baar CTE define karte ho aur phir usko multiple places par refer kar sakte ho, jo code duplication ko reduce karta hai aur errors ke chances kam karta hai.


--7. STEP-BY-STEP LOGICAL APPROACH: CTE aapko queries ko step-by-step likhne ka approach deta hai. Jaise pehle data filter karo, phir uska aggregation karo, aur phir final result nikalo—har step ko alag CTE mein likh sakte ho. Isse complex business logic ko samajhna aur maintain karna kaafi easy ho jaata hai.


--8. RECURSIVE CTE KA USE: CTE ka ek advanced type hota hai jise recursive CTE kehte hain. Iska use hierarchical data handle karne ke liye hota hai, jaise employee-manager relationships, tree structures, ya category hierarchies. Ye feature powerful hai kyunki is tarah ka data handle karna normal subqueries se difficult hota hai.


--9. PERFORMANCE CONSIDERATIONS: CTE ka use hamesha performance improve kare, ye zaruri nahi hai. Kai cases mein SQL optimizer CTE aur subquery ko same tarike se treat karta hai. Lekin CTE ka main benefit performance nahi, balki readability, maintainability aur clean query structure hai—jo long term mein development ko efficient banata hai.


--10. OVERALL PURPOSE (SUMMARY): Short mein, CTE ka main goal hai complex SQL queries ko modular banana—taaki unhe easily samjha, maintain aur debug kiya ja sake. Ye especially useful hota hai jab aap large datasets aur multi-step data processing ke saath kaam kar rahe hote ho.

-----------------------------------------------------------------------------------------------------------------------------------------

																											
																											
																									--DIFFERENCE BETWEEN
																				--SUBQUERY AND CTE(COMMON TABLE EXPRESSION) 


--1. SUBQUERY ===> executes from bottom to top (subquery to main query ----> firstly we will see subquery at the bottom and main	query at the top).
--1. CTE =====> executes from top to bottom (suquery to main query ----> firstly we will see subquery at top and main query at	 bottom).


--2. The subquery introducing an intermediate result that is used later from the main query. Like same for the CTE, it present like an intermediate table that is used as well from the main query.
		

--3. THE BIGGEST DIFFERENCE BETWEEN THEM:

		--1. In the subquery the result can be used only once, We cannot have anothe place in the main query where we go and reuse the	 results from the subquery. We can use it maximum in one position and only once.

		--2. In CTE, Think of Sales table as virtual table and not only we can use it in one place	in the main query, you can go and use it in	many other places, So we can go and join it again	, That means we can use the output from the CTE query two different places in the main query or maybe from three different places.

		
--4. DIFFRENCE ===> We think about the result of CTE as a table , so we can go and select, join with any other table, Its like a hidden	virtual table lives inside our query , but subquery its totally different , Its a result for one position in the main	query and its used only once.


--------------------------------------------------------------------------------------------------------------------------------------------



																							  --WHEN TO USE 
																								   --WHY CTE

--1. READABILITY
--2. MODULARITY
--3. REUSABILITY

------------------------------------------------------------------------------------------------------------------------------------------


																								 --HOW DATABASE 
																									--EXECUTE CTE


-----------------------------------------------------------------------------------------------------------------------------------------


																									
																									 --CTE TYPES


--1. NON-RECURSIVE CTE
		--1. Standalone CTE
		--2. Nested CTE

--2. RECURSIVE CTE

-----------------------------------------------------------------------------------------------------------------------------------------
 


																									  --NON-RECURSIVE CTE
																											--STANDALONE CTE


--1. STANDALONE CTE ====> Defined and used independently. Runs independently as its self contained and does not rely on other CTE or	queries

--2. SYNTAX:  with CTE-name as 
							 --(select ...
							 -- from ...
								--where ...
								--)

-----------------------------------------------------------------------------------------------------------------------------------------


																								       
																											  --TASK -1
																											 --PROJECT


--STEP-1. FIND THE TOTAL SALES PER CUSTOMER

use SalesDB;


--WITH CTE_Total_Sales as (
--	select
--	CustomerID,
--	Sum(Sales) as TotalSales
--	from Sales.Orders
--	group by CustomerID
--)
---- main query
--select
--c.CustomerID,
--c.FirstName,
--c.LastName,
--cts.TotalSales
--from Sales.Customers c 
--left join CTE_Total_Sales cts
--on cts.CustomerID = c.CustomerID
--Order by CustomerID desc


--CTE RULE

--1. You cannot use ORDER BY directly within the CTE

------------------------------------------------------------------------------------------------------------------------------------------



																					      --MULTIPLE STANDALONE CTE

/*

1. SYNTAX ::
							With CTE_name1 as 
							(
								select ..
								from ..                   cte-query defination
								where ..
							)
							, CTE_name2 as 
							(
								select ..
								from ..										cte-query defination
								where ..
							)
							select ..
							from CTE_name1
							join CTE_name2							main query
							where ..

*/
-----------------------------------------------------------------------------------------------------------------------------------------


																											--PROJECT -STEP-2


--STEP-2: FIND THE LAST ORDER DATE PER CUSTOMER


--With CTE_Total_Sales as (
--	select
--	CustomerID,
--	sum(Sales) as TotalSales
--	from Sales.Orders
--	group by CustomerID
--),
----STEP -2 Find the last order date for each customer
--CTE_Last_Order as (
--	select
--	CustomerID,
--	max(OrderDate) as Last_Order
--	from Sales.Orders
--	group by CustomerID
--)
----main query
--select
--c.CustomerID,
--c.FirstName,
--c.LastName,
--cts.TotalSales,
--clo.Last_Order
--from Sales.Customers c
--left join CTE_Total_Sales cts
--on cts.CustomerID = c.CustomerID
--left join CTE_Last_Order as clo
--on clo.CustomerID = c.CustomerID

-----------------------------------------------------------------------------------------------------------------------------------------


																										--NON-RECURSIVE CTE
																												--NESTED CTE


--1. NESTED CTE  :::::====>  CTE inside another CTE, A nested CTE uses a result of another CTE, so it can't run independently.


--2. SYNTAX ===> With CTE-name1 as
--								 (
--									select ..
--									From ..
--									where ..
--								 )
--								 , CTE-name2 as
--								 (
--								  select ..
--									from CTE-name1
--									where ..
--								 )
--								 select..
--								 from CTE-name2
--								 Where ..


------------------------------------------------------------------------------------------------------------------------------------------


																								--PROJECT-PART-3 (NESTED CTE)


--STEP -3 : RANK CUSTOMERS BASED ON TOTAL SALES PER CUSTOMER.

--With CTE_Total_Sales as (
--	select
--	CustomerID,
--	sum(Sales) as Total_Sales
--	from Sales.Orders
--	group by CustomerID
--),
----STEP -2: Find the last order date for each customer
--CTE_Last_Order as (
--	select
--	CustomerID,
--	max(OrderDate) Last_Order
--	from Sales.Orders
--	group by CustomerID
--),
----STEP-3 : Rank customers based on total sales per customer.
--CTE_Customer_Rank as (
--	select
--	CustomerID,
--	Total_Sales,
--	Rank() over(Order by Total_Sales desc) as CustomerRank
--	from CTE_Total_Sales
--)
----select * from CTE_Customer_Rank
----main query
--select
--c.CustomerID,
--c.FirstName,
--c.LastName,
--cts.Total_Sales,
--clo.Last_Order,
--ccr.CustomerRank
--from Sales.Customers c
--left join CTE_Total_Sales cts
--on cts.CustomerID = c.CustomerID
--left join CTE_Last_Order clo
--on clo.CustomerID = c.CustomerID
--left join CTE_Customer_Rank ccr
--on ccr.CustomerID = c.CustomerID
----order by CustomerRank desc

-----------------------------------------------------------------------------------------------------------------------------------------



																								--PROJECT -PART-3 (NESTED CTE)


--STEP-4: SEGMENT CUSTOMER BASED ON THEIR TOTAL SALES

/*
With CTE_Total_Sales as (
	select
	CustomerID,
	sum(Sales) TotalSales
	from Sales.Orders
	group by CustomerID
),
--STEP -2: Find the last order date for each customer
CTE_Last_Order as (
	select
	CustomerID,
	max(OrderDate) LastOrder
	from Sales.Orders
	group by CustomerID
),
--STEP-3 : Rank customers based on total sales per customer.
CTE_Rank_Customer as (
	select
	CustomerID,
	TotalSales,
	rank() over(order by TotalSales desc) CustomerRank
	from CTE_Total_Sales
),
--STEP-: Segement customers based on their sales (NESTED CTE)
CTE_Customer_Segments as (
	select
	CustomerID,
	TotalSales,
	Case when TotalSales > 100 then 'High'
			 when TotalSales > 50 then 'Medium'
			 else 'Low'
	end CustomerSegments
  from CTE_Total_Sales
)
--main query
select
c.CustomerID,
c.FirstName,
c.LastName,
cts.TotalSales,
clo.LastOrder,
crc.CustomerRank,
ccs.CustomerSegments
from Sales.Customers c
left join CTE_Total_Sales cts
on cts.CustomerID = c.CustomerID
left join CTE_Last_Order clo
on clo.CustomerID = c.CustomerID
left join CTE_Rank_Customer crc
on crc.CustomerID = c.CustomerID
left join CTE_Customer_Segments ccs
on c.CustomerID = ccs.CustomerID
--order by CustomerRank Desc
*/
-----------------------------------------------------------------------------------------------------------------------------------------


																												--CTE
																									--BEST PRACTICES


--1. Rethink and refactor	your CTEs before startin a new one

--2. Don't use more than 5 CTEs in one query; Otherwise	, your code will be hard to understand and maintain.

-------------------------------------------------------------------------------------------------------------------------------------------



																												--	TYPE2 
																										--RECURSIVE CTE


--1. NON RECURSIVE CTE ------->  is executed only once without any repetition
--2. RECURSIVE CTE --------> Self refrencing query that repeatedly processes data until a specific condition is made.

--3. If we have hierarchical structure and we want to navigate and travel through the hierarchy then we would use RECURSIVE CTE

------------------------------------------------------------------------------------------------------------------------------------------


																										--RECURSIVE CTE
																												--	SYNTAX


--SYNTAX ---> 
--								WITH CTE-Name as 
--								(
--								 select ..
--								 from ..              -----------------> This first query is ANCHOR QUERY
--								 where ..

--								 UNION ALL / UNION

--								 select ..
--								 from CTE-Name      -----------------> RECURSIVE QUERY
--								 where [CREAK CONDITION]
--								)

--								Select ...
--								From CTE-Name       -----------------> Main query
--								Where ...


--2. It executes Anchor query once and recursive query in loop again and again until the specified condition is meet

------------------------------------------------------------------------------------------------------------------------------------------


																								
																								    --TASK - 4

--GENERATE A SEQUENCE OF NUMBERS FROM 1 TO 20 
/*

With Series as (
	--ANCHOR QUERY
	select
	1 as MyNumber
	union all
	--RECURSIVE QUERY
	select
	MyNumber + 1
	from Series
	where Mynumber < 20
	--where Mynumber < 1000
)
select
*
from Series
Option (MAXRECURSION 30)  ----> Wen can change the maximum recursion from here
--option (maxrecursion 5000)
*/

------------------------------------------------------------------------------------------------------------------------------------------


																								
																								     --TASK - 5


--SHOW THE EMPLOYEE HIERARCHY BY DISPLAYING EACH EMPLOYEES LEVEL WITHIN THE ORGANIZATION

--select
--*
--from Sales.Employees


--;With CTE_Emp_Hierarchy as(
--	--ANCHOR QUERY
--	select
--	EmployeeID,
--	FirstName,
--	ManagerID,
--	1 as Level	
--	from Sales.Employees
--	Where ManagerID is Null
--	union all
--	--RECURSIVE QUERY	
--	select
--	e.EmployeeID,
--	e.FirstName,
--	e.ManagerID,
--	Level + 1
--	from Sales.Employees as e
--	Inner join CTE_Emp_Hierarchy ceh
--	on e.ManagerID = ceh.EmployeeID
--)
----Main Query
--select
--*
--from CTE_Emp_Hierarchy

-----------------------------------------------------------------------------------------------------------------------------------------
/*

																											 --CTE
																										--SUMMARY


1. CTE ---> Common table expression is Temporary, named result set that can be used multiple times within the query

2. ADVANTAGES: 
		1. Readability ---> Breaks down query into smaller pieces
		2. Modularity ---> Pieces are easy to manage, develop and self contained
		3. Reusablity ---> Reduce rendundancy in a query 
		4. Rescursive ---> Iteration and looping in sql


3. Result of CTE is like a table but can't be used from multiple queries.

4. TIP ----> Do not use more than 5 CTE in a query.

*/
------------------------------------------------------------------------------------------------------------------------------------------



																							--DIFFERENCE BETWEEN
																		--SUBQUERY VS CTE VS TEMP VS CTAS VS VIEW


/*
--STORAGE
		1. Memory : Subquery, CTE
		2. Disk : Temp, CTAS
		3. No Storage : View

--LIFE TIME
		1.Temporary : Subquery, CTE, Temp
		2.Permanant : CTAS, View

--WHEN DELETED
		1. End of query
		2. End of session
		3. DDL-Drop

--SCOPE
		1.	Single-query : Subquery, CTE
		2. Mult-query : Temp, CTAS, View

--REUSABILITY
		1. Limited : Subquery (1-place, 1-query), CTE ( Multi-places, 1-query)
		2. Medium : Temp (Multi queries during session)
		3. High : CTAS, Views (multi queries)

UPDATE
		1. YES : Subquery, CTE, View
		2. NO : Temp, CTAS

*/