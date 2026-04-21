
																																								
																																								--VALUE WINDOW FUNCTIONS


--1. Access a value from other row
		--1. Lag -------> To see Previous row data
		--2. Lead ------> To see Next Row data
		--3. First_value() -----> To see the first row data
		--4. Last_value() ------> To see the last row data

--2. Must required the ORDER BY clause 

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------


																					--																				#VALUE FUNCTION TABLE


--				|	EXPRESSION			| PARTITION CLAUSE		| ORDER CLAUSE                   |  FRAME CLAUSE   
--LEAD(expr,offset,default)	|												|																		|												| Not allowed
--LAG(expr,offset,default) 	| all data						    |	  optional											    |	required						    |------------------
--FIRST_VALUE(expr)			  |	types								  |																		|												| Optional
--LAST_VALUR(expr)		    |												|																		|												| should be used



/*
| Function    | Expression  | Partition | Order    | Frame         |
| ----------- | ----------- | --------- | -------- | ------------- |
| LEAD        | value lena  | optional  | required | ❌ not allowed |
| LAG         | value lena  | optional  | required | ❌ not allowed |
| FIRST_VALUE | first value | optional  | required | optional      |
| LAST_VALUE  | last value  | optional  | required | ⚠️ important  |



Achha 👍 — tumne jo table likha hai wo **Value Window Functions ka summary** hai, lekin thoda confusing format mein hai.
Main isko **simple language + clean structure** mein samjhaata hoon 👇

---

# 🎯 Value Window Functions kya hote hain?

👉 Ye functions **kisi aur row ki value laate hain** (same row ka calculation nahi)

👉 Matlab:

> “Current row ke aas-paas ki value dikhao”

---

# 📊 Tumhare functions

## 1️⃣ `LEAD()`

### 🔹 Kya karta hai?

👉 **Next row ki value deta hai**

```sql
LEAD(column, offset, default)
```

* offset = kitni rows aage
* default = agar value na mile

---

### 🔹 Example samajh

| Price | LEAD |
| ----- | ---- |
| 10    | 20   |
| 20    | 30   |
| 30    | NULL |

---

### 🔑 Rule:

* ❌ Frame clause allowed nahi hota
* ✅ Order by zaroori hota hai (warna next kaise pata chalega?)

---

---

## 2️⃣ `LAG()`

### 🔹 Kya karta hai?

👉 **Previous row ki value deta hai**

```sql
LAG(column, offset, default)
```

---

### 🔹 Example

| Price | LAG  |
| ----- | ---- |
| 10    | NULL |
| 20    | 10   |
| 30    | 20   |

---

### 🔑 Rule:

* ✅ Order by required
* ❌ Frame clause use nahi hota

---

---

## 3️⃣ `FIRST_VALUE()`

### 🔹 Kya karta hai?

👉 **Window ka first value deta hai**

---

### Example:

| Price | FIRST_VALUE |
| ----- | ----------- |
| 10    | 10          |
| 20    | 10          |
| 30    | 10          |

---

### 🔑 Rule:

* ✅ Partition use kar sakte ho
* ✅ Order by use hota hai
* ✅ Frame clause optional

---

---

## 4️⃣ `LAST_VALUE()`

### 🔹 Kya karta hai?

👉 **Window ka last value deta hai**

---

### ⚠️ Important confusion

👉 Ye default me galat lagta hai agar frame define nahi karte

---

### Example (default behavior ❌)

| Price | LAST_VALUE |
| ----- | ---------- |
| 10    | 10         |
| 20    | 20         |
| 30    | 30         |

👉 Ye last nahi lag raha 😅

---

### ✅ Correct use:

```sql
LAST_VALUE(price) 
over(order by price 
rows between unbounded preceding and unbounded following)
```

---

### Output:

| Price | LAST_VALUE |
| ----- | ---------- |
| 10    | 30         |
| 20    | 30         |
| 30    | 30         |

---

### 🔑 Rule:

* ⚠️ Frame clause **zaroor lagao**
* Tabhi actual last milega

---

# 📌 Tumhare table ka matlab (decode)

| Function    | Expression  | Partition | Order    | Frame         |
| ----------- | ----------- | --------- | -------- | ------------- |
| LEAD        | value lena  | optional  | required | ❌ not allowed |
| LAG         | value lena  | optional  | required | ❌ not allowed |
| FIRST_VALUE | first value | optional  | required | optional      |
| LAST_VALUE  | last value  | optional  | required | ⚠️ important  |

---

# 🧠 Easy summary

* `LEAD` → next row
* `LAG` → previous row
* `FIRST_VALUE` → first value
* `LAST_VALUE` → last value

---

# 🎯 Final one-line

👉 **Value window functions = “current row ke aas-paas ki value nikalna”**

---

Agar chaho to main tumhare **Products ya Orders table pe in sabka output dikha ke full clarity de sakta hoon 👍**

*/


-----------------------------------------------------------------------------------------------------------------------------------------------------------------------


																																									--VALUE WINDOW FUNCTION
																																									--	1. LEAD / LAG


--1. LEAD() ---> Access a value from the next value within a window
--2. LAG() ----> Access a valur from the previous value within a window


----------------------------------------------------------------------------------------------------------------------------------------------------------------------------


																																											--LEAD/LAG USE CASE
																																				--(MOM) MONTH OVER MONTH ANALYSIS


--1. TIME SERIES ANALYSIS ---> THE PROCESS OF ANALYZING THE DATA TO UNDERSTAND PATTERNS, TRENDS, BEHAVIOUR																OVERTIME

--				1. YEAR-OVER-YEAR(YOY)  ----> Analyze the overall growth or decline of business's performance	overtime
--				2. MONTH-OVER-MONTH(MOM) ----> Analyze short term trends and discover patterns in seasonality

----------------------------------------------------------------------------------------------------------------------------------------------------------------------


																							--TASK-1

--ANALYIZE THE MONTH OVER MONTH PERFORMANCE BY FINDING THE PERCENTAGE CHANGE IN SALES BETWEEN THE CURRENT AND PREVIOUS MONTH

use SalesDB

--select
--OrderID,
--OrderDate,
--Month(OrderDate) OrderMonth,
--Sales
--from Sales.Orders


--select
--Month(OrderDate) OrderMonth,
--Sum(Sales) TotalSalesByMonthS
--from Sales.Orders
--group by Month(OrderDate)


--select 
--Month(OrderDate) OrderMonth,
--sum(Sales) TotalSales,
--Lag(sum(Sales)) over(order by month(OrderDate)) previousMonth
--from Sales.Orders
--group by Month(OrderDate)


--select
--Month(OrderDate) OrderMonth,
--sum(Sales) TotalSales,
--Lag(sum(Sales),2) over(order by Month(OrderDate)) PreviousMonth
--from Sales.Orders
--group by Month(OrderDate)


--select
--Month(OrderDate) OrderMonth,
--sum(Sales) TotalSales,
--Lag(sum(Sales),2,0) over(Order by Month(OrderDate) ) PreviousMonthDetails
--from Sales.Orders
--group by Month(OrderDate)


------------------------------------------------------
--THIS IS THE ACTUAL TASK TO DO NOW SEE
------------------------------------------------------
--select
--*,
--CurrentMonthSales - PreviousMonthSales  as MoM_change,
--round(cast((CurrentMonthSales - PreviousMonthSales) as float)/PreviousMonthSales * 100,2)  as PercentSales_MoM
--from(
--	select 
--	Month(OrderDate) OrderMonth,
--	sum(Sales) CurrentMonthSales,
--	lag(sum(Sales)) over(Order by Month(OrderDate)) PreviousMonthSales
--	from Sales.Orders
--	group by Month(OrderDate)
--)t

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------


																																			
																																														--LEAD/LAG USE CASE
																																									--CUSTOMER RETENTION ANALYSIS


--1. Measure customer behaviour and loyalty to help businesses to built strong relationship with customers



																																																--TASK-2

--ANALYZE CUSTOMERS LOYALTY BY RANKING CUSTOMERS BASED ON AVERAGE NUMBER OF DAYS	BETWEEN ORDERS
--select
--CustomerID,
--OrderID,
--OrderDate,
--rank() over(Partition by CustomerID order by OrderDate) RankingOfEachCustomer
--from Sales.Orders


--select
--CustomerID,
--avg(DaysUntilNextOrder) avgDays,
--rank() over(Order by coalesce(avg(DaysUntilNextOrder),999999)) as RankAvg
--from(
--	select
--	OrderID,
--	CustomerID,
--	OrderDate CurrentOrder,
--	lead(OrderDate) over(Partition by CustomerID order by OrderDate) NextOrder,
--	Datediff(day, OrderDate, lead(OrderDate) over(Partition by CustomerID order by OrderDate)) DaysUntilNextOrder
--	from Sales.Orders
--)t
--group by CustomerID


----------------------------------------------------------------------------------------------------------------------------------------------------------------------------


																																								
																																														--VALUE WINDOW FUNCTION
																																													--FIRST_VALUE / LAST_VALUE


--1. FIRST_VALUE ==> Access a value from the first row within a window
--2. LAST_VALUE ==> Access a value from the last row within a window
	
																																	
																																	--TASK-3

--FIND THE LOWEST AND HIGHEST SALES FOR EACH PRODUCT

--select
--OrderID,
--ProductID,
--Sales,
--first_value(Sales) over(partition by ProductID order by Sales) LowestToHighest,
--first_value(Sales) over(Partition by ProductID order by Sales desc) HighestToLowest
--from Sales.Orders


--select
--OrderID,
--ProductID,
--Sales,
--last_value(Sales) over(Partition by ProductID order by Sales desc
--	rows between current row and unbounded following) LowestValue,
--last_value(Sales) over(Partition by ProductID order by Sales 
--	rows between current row and unbounded following) HighestValue
--from Sales.Orders


--select
--OrderID,
--ProductID,
--Sales,
--max(Sales) over(Partition by ProductID) maximumValue,
--min(Sales) over(Partition by ProductID) minimumValue
--from Sales.Orders


--select
--OrderID,
--ProductID,
--Sales,
--First_value(Sales) over(partition by ProductID order by Sales) LowestToHighest,
--Last_value(Sales) over(Partition by ProductID order by Sales rows between current Row and unbounded following) HighestToLowest
--from Sales.Orders

---------------------------------------------------------------------------------------------------------------------------


																										--TASK-4

--FIND THE DIFFERENCE IN SALES BETWEEN THE CURRENT AND THE LOWEST SALES

--select
--OrderID,
--ProductID,
--Sales,
--first_value(Sales) over(Partition by ProductID order by Sales) lowestValue,
--last_value(Sales) over(Partition by ProductID order by Sales rows between current row and unbounded following) HighestValue,
--Sales - first_value(Sales) over(partition by ProductID order by Sales) DifferenceOfSale
--from Sales.Orders

-------------------------------------------------------------------------------------------------------------------------------------


																					--VALUE WINDOW FUNCTION
																								--SUMMARY

--1. Allow Access specific value from another row


--2. Types
		--1. Previous value ==> LAG()
		--2. Next value ==> LEAD()
		--3. First value ==> FIRST_VALUE()
		--4. Last value ==> LAST_VALUE()


--3. RULES
		--1. Expression	 ==> Any Data Type
		--2. Order by  ==> Required 
		--3. Frame ==> Optional


--4. USE CASES
		--1. Time Series Analysis ==> MoM + YoY
		--2. Time Gaps Analysis ==> Customer Retention
		--3. Comparison Analysis ==> Extreme ---> Highest
																	      ---> Lowest





