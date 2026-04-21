	
--========================================================================================================
																		--AGGREGATE WINDOW FUNCTION
																			--WINDOW FUNCTION COUNT()

--1. RETURNS THE NUMBER OF WINDOWS WITHIN A WINDOW
--2. COUNT(*) ====> COUNT ALL THE ROWS IN A TABLE REGARDLESS OF WHETHER ANY VALUE IS NULL
--3. COUNT(COULUMN) ===> COUNT THE NUMBER OF NON NULL VALUES IN THE COLUMN
--4. COUNT(*) COUNTS THE NUMBER OF VALUES IN A COLUMN REGARDLESS OF THEIR DATATYPE
--5. COUNTS THE NUMBER OF ROWS INCLUDING DUPLICATES, NOT THE UNIQUE VALUES
--=========================================================================================================


----------------------------------------------------------------------------
																			--TASK-1
--FIND THE TOTAL NUMBER OF ORDERS
----------------------------------------------------------------------------
use SalesDB

--select
--count(*) TotalOrders
--from Sales.Orders


--------------------------------------------------------------------------------------------------------------------------------
--FIND THE TOTAL NUMBER OF ORDERS ADDITIONALLY PROVIDE DETAILS SUCH AS ORDERID AND ORDERDATE
--------------------------------------------------------------------------------------------------------------------------------
--select
--OrderID,
--OrderDate,
--count(Sales) over() TotalOrders
--from Sales.Orders


---------------------------------------------------------------------------
--FIND THE TOTAL NUMBER OF ORDERS FOR EACH CUSTOMER
---------------------------------------------------------------------------
--select
--CustomerID,
--Sales,    --easy way
--count(*) over() TotalCustomers,
--count(*) over(partition by CustomerID) OrdersForCustomer
--from Sales.Orders


--select
--CustomerID,
--count(*) TotalSalesEachCust
--from Sales.Orders
--group by CustomerID


---------------------------------------------------------------------------------------------------------------
																					--TASK-2
--FIND THE TOTAL NUMBER OF CUSTOMERS ADDITIONALLY PROVIDE ALL CUSTOMER DETAILS
---------------------------------------------------------------------------------------------------------------
--select
--*,
--count(*) over() TotalCustomers
--from Sales.Customers


-------------------------------------------------------------------------------------
--FIND THE TOTAL NUMBER OF THE SCORE FOR THE CUSTOMER
-------------------------------------------------------------------------------------
--select
--*,
--count(Score) over() as TotalScoresValid,
--count(Country) over() as TotalCountry
--from Sales.Customers


------------------------------------------------------
--USING THE * OR 1(OR ANY NUMBER)
------------------------------------------------------
--select 
--*,
--Count(*) over() TotalCustomerStar,
--Count(1) over() TotalCustomerOne
--from Sales.Customers



--=========================================================================================================
																					--DATA QUALITY ISSUE

--1. DUPLICATES LEADS TO INACCURACIES IN ANALYSIS.
--2. COUNT() CAN BE USED TO IDENTIFY DUPLICATES
--=========================================================================================================

																						
---------------------------------------------------------------------------------------------------------------------------
																						--TASK-3

--CHECK WHETHER THE TABLE ORDERS CONTAINS ANY DUPLICATE ROWS
		--1.DIVIDE THE DATA BY PRIMARY KEY(ORDERID)
		--2.MAXIMUM ROW FOR EACH WINDOW SHOULD BE 1 OTHERWISE THERE ARE DUPLICATES PRESENT
---------------------------------------------------------------------------------------------------------------------------
--select 
--OrderID,
--CustomerID,
--count(*) over(partition by CustomerID) as CheckPK   --duplicates are there so instead of 1 there will be values other than 1 for eg: 2,3,4 etc
--from Sales.Orders


--select
--OrderID,
--count(*) over(partition by OrderID) as CheckPK
--from Sales.Orders


--------------------------------------------------------------------------
--CHECKING "OrderArchieve" TABLE FOR DUPLICATES
--------------------------------------------------------------------------
--select
--* 
--from Sales.OrdersArchive

--select
--Count(*) over(Partition by OrderID) as CountPK  --duplicates are present here
--from Sales.OrdersArchive


---------------------------------------------
--USING SUBQUERY
---------------------------------------------
--select
--* 
--from(
--	select
--	OrderID,
--	Count(*) over(partition by OrderID) as CountUniquePK
--	from Sales.OrdersArchive
--)t where CountUniquePK > 1



--========================================================================================================
																					--USES OF COUNT

--#1. OVERALL ANALYSIS	
--#2. CATEGORY ANALYSIS
--#3. QUALITY CHECKS ; IDENTIFY NULLS
--#4. QUALITY CHECKS ; INDENTIFY DUPLICATES
--=========================================================================================================



--==========================================================================
																				    --SUM
																		--AGGREGATION FUNCTION

--1. RETURNS THE SUM OF VALUE WITHIN A WINDOW
--2. SUM ACCPETS ONLY NUMBERS
--==========================================================================


-------------------------------------------------------------------------------------
																		--TASK-1

/* FIND THE TOTAL SALES ACROSS ALL ORDERS
AND THE TOTAL SALES FOR EACH Product
ADDITONALLY PROVIDE DETAILS SUCH AS ORDER ID, ORDER DATE */	
-------------------------------------------------------------------------------------
--select
--OrderID,
--OrderDate,
--ProductID,
--Sales,
--sum(Sales) over() as TotalSales,
--sum(Sales) over(partition by ProductID) as SalesByProduct
--from Sales.Orders


																						
--===================================================================================
																			--COMPARISON USE CASES
--1. COMPARE THE CURRENT VALUE AND AGGREGATED VALUE OF WINDOW FUNCTIONS
--===================================================================================


------------------------------------------------------------------------------------------------------
																					--TASK-2
--FIND THE PERCENTAGE CONTRIBUTION OF EACH PRODUCT SALES TO THE TOTAL SALES
------------------------------------------------------------------------------------------------------
--select
--OrderId,
--OrderDate,
--Sales,
--sum(Sales) over() TotalSales,
--round(cast(Sales as float)/sum(Sales) over() * 100,2) as PercentContribute
--from Sales.Orders


--========================================================================================================
																										--AVG()
																							--WINDOW FUNCTION

--RETURNS THE AVERAGE VALUES WITHIN A WINDOW
--========================================================================================================


-----------------------------------------------------------------------------------------------------------------
																						--TASK-3
--FIND THE AVERAGE SALES ACROSS ALL ORDERS AND THE AVERAGE SALES FOR EACH ORDER
-----------------------------------------------------------------------------------------------------------------
--select
--OrderID,
--OrderDate,
--Sales,
--productID,
--avg(Sales) over() AverageSales,
--avg(Sales) over(partition by ProductID) AvgSalesProduct
--from Sales.Orders


-------------------------------------------------------------------------------------------------------------------------------------------
																										--TASK-4
--FIND THE AVERAGE SCORE OF CUSTOMERS. ADDITONALLY , PROVIDE DETAILS SUCH AS CUSTOMER ID AND LASTNAME
-------------------------------------------------------------------------------------------------------------------------------------------
--select
--*
--from Sales.Customers


--select
--CustomerID,
--LastName,
--avg(Score) over() WrongAvg,
--avg(coalesce(Score, 0)) over() AvgScoreWithoutNull
--from Sales.Customers


----------------------------------------------------------------------------------------------------------------
																							--TASK-5
--FIND THE ORDERS WHERE SALES ARE HIGHER THAN THE AVERAGE SALES ACROSS ALL ORDERS
----------------------------------------------------------------------------------------------------------------
--select 
--OrderID,
--ProductID,
--Sales,
--avg(Sales) over() as avgScore
--from Sales.Orders


--select   --have to use subquery as we are using window function we can't use directly the where clause
--*
--from(
--	select 
--	OrderID,
--	ProductID,
--	Sales,
--	avg(Sales) over() as avgScore
--	from Sales.Orders
--)t where Sales > avgScore



--===========================================================================================================
																								--MIN/MAX
																				--AGGREGATE WINDOW FUNCTION

--1. MIN() ==> RETURNS THE LOWEST VALUE WITHIN THE WINDOW
--2. MAX() ==> RETURNS THE HIGHEST VALUE WITHIN THE WINDOW
--===========================================================================================================


---------------------------------------------------------------------------------------------
																		--TASK-6
/*
FIND THE HIGHEST AND LOWEST SALES OF ALL ORDERS
FIND THE HIGHEST AND LOWEST SALES FOR EACH PRODUCT
ADDITONALLY PROVIDE THE DETAILS SUCH AS ORDERID, ORDERDATE */
---------------------------------------------------------------------------------------------
--select
--OrderID,
--OrderDate,
--ProductID,
--Sales,
--min(Sales) over() as MinSales,
--max(Sales) over() as MaxSales,
--min(Sales) over(partition by ProductID) as MinSalesOfProduct,
--max(Sales) over(partition by ProductID) as MaxSalesOfProduct
--from Sales.Orders


--------------------------------------------------------------------------------
														--TASK-7
--SHOW THE EMPLOYEES WITH THE HIGHEST SALARIES
--------------------------------------------------------------------------------
select
*
from Sales.Employees


-------------------------------------------------------------------------------------------------------------------------
--AN AGGREGATE MAY NOT APPEAR IN THE WHERE CLAUSE UNLESS IT IS IN A SUBQUERY CONTAINED IN A HAVING CLAUSE OR A SELECT LIST, AND THE COLUMN BEING AGGREGATED IS AN OUTER REFERENCE.
-------------------------------------------------------------------------------------------------------------------------
--select *
--from Sales.Employees
--where Salary = max(Salary) -- this will give error as we didn't use without subuery


--select
--*
--from Sales.Employees
--having Salary = max(Salary) -- This will also give error because we need to use aggregate function


--select 
--*
--from(
--	select
--	*,
--	Max(Salary) over() HighestSalary
--	from Sales.Employees
--)t where Salary = HighestSalary


---------------------------------------------------------------------------------------------------------------------------
																								--TASK-8
--CALCULATE THE DEVIATION OF EACH SALE FROM BOTH THE MINIMUM AND MAXIMUM SALES AMOUNTS
---------------------------------------------------------------------------------------------------------------------------
--select
--OrderID,
--OrderDate,
--Sales,
--min(Sales) over() LowestSales,
--max(Sales) over() HighestSales,
--Sales - Min(Sales) over() DeviationFromMinimum,
--Max(Sales) over() - Sales DeviationFromMaximum
--from Sales.Orderss



--==============================================================================================================================================================
																																	--ANALYTICAL USE CASE
																															--RUNNING AND ROLLING TOTAL
/*
1. THE KEY USE CASE FOR THOSE TWO CONCEPTS IS TO DO TRACKING. FOR EG: TRACKING CURRENT SALES WITH TARGET	 SALES
2. TREND ANALYSIS ====> PROVIDES INSIGHTS INTO HISTORICAL PATTERN
3. ACTUAL WORK :=====> THEY AGGREGATE SEQUENCE OF MEMBERS, AND AGGREGATION IS UPDATED EACH TIME A NEW	MEMBER IS ADDED. WE ALSO CALL IT "ANALYSIS														OVER TIME"
4. RUNNING TOTAL =====> AGGREGATE ALL THE VALUES FROM THE BEGINNING UP TO THE CURRENT POINT WITHOUT	 DROPPING OFF OLDER DATA.
5. ROLLING TOTAL =====>	AGGREGATAE ALL THE VALUES WITHIN A FIXED TIME WINDOW (EG: 30 DAYS). AS NEW DATA IS	ADDED , THE OLDEEST DATA POINT IS DROPPED
														(ROLLING/SHIFTING WINDOW)
*/
--==============================================================================================================================================================




--==============================================================================================================================================================
																																--RUNNING TOTAL/ ROLLING TOTAL
																																			--EXPLAINATION
/*
Bilkul 👍 — chalo **“Running Total”** aur **“Rolling Total”** dono concepts ko **step-by-step aur simple language** mein samjhte hain, saath hi thoda mathematical aur real-life example bhi lenge.
---

## 🧮 1. **Running Total (Cumulative Total)**
### 🔹 **Definition:**

Running total ka matlab hota hai — **start se lekar current point tak ka total**.
Yani, aap jitne bhi data points (values) add karte ja rahe ho, sabko continuously add karke total nikalte jaate ho.
Isme **purane data points kabhi drop nahi hote**, sab include hote hain.

---

### 🔹 **Formula:**

Agar aapke paas values hain:

> Sales = [100, 200, 150, 50, 300]

To **Running Total** hoga:

| Month | Sales |   Running Total |
| :---- | ----: | --------------: |
| Jan   |   100 |             100 |
| Feb   |   200 | 100 + 200 = 300 |
| Mar   |   150 | 300 + 150 = 450 |
| Apr   |    50 |  450 + 50 = 500 |
| May   |   300 | 500 + 300 = 800 |

---

### 🔹 **Key Points:**

1. **Start se current tak** ka total hota hai.
2. **Koi data drop nahi hota.**
3. Use hota hai jab aapko cumulative progress track karni ho — jaise:

   * Total sales till date
   * Total revenue earned so far
   * Total users signed up till today

---

### 🔹 **Example in Real Life:**

Socho aap ek gym membership sales track kar rahe ho:

| Day | New Memberships | Running Total |
| :-- | --------------: | ------------: |
| 1   |               5 |             5 |
| 2   |               3 |             8 |
| 3   |               7 |            15 |
| 4   |               2 |            17 |
| 5   |               6 |            23 |

→ Yahan aapko **total memberships so far** milti hain, har naye din ke saath updated cumulative total.

---

## 📊 2. **Rolling Total (Moving Total / Moving Sum)**

### 🔹 **Definition:**

Rolling total (ya Moving total) ka matlab hota hai — ek **fixed time window** (jaise last 7 days, last 30 days, last 3 months, etc.) ke andar ke data ka total.
Jaise hi naya data aata hai, **sabse purana data drop ho jata hai**.
Isliye isko “**Rolling Window**” ya “**Shifting Window**” bhi kehte hain.

---

### 🔹 **Formula Example:**

Same data lete hain:

> Sales = [100, 200, 150, 50, 300]

Agar hum **Rolling Total (3-month window)** nikalte hain, to iska matlab hai:
Har point par pichle **3 months ka total** nikalna.

| Month | Sales | Rolling Total (3-month) |
| :---- | ----: | ----------------------: |
| Jan   |   100 | 100 (sirf 1 month data) |
| Feb   |   200 |         100 + 200 = 300 |
| Mar   |   150 |   100 + 200 + 150 = 450 |
| Apr   |    50 |  (200 + 150 + 50) = 400 |
| May   |   300 |  (150 + 50 + 300) = 500 |

→ Notice karo ki April se hum **sabse purana month drop** kar rahe hain (Jan data drop hua), kyunki hum sirf last 3 months dekh rahe hain.

---

### 🔹 **Key Points:**

1. **Fixed window** (e.g. 7 days, 30 days, 3 months) hoti hai.
2. **Purane data points drop ho jaate hain** jaise hi window aage roll karti hai.
3. Ye **short-term trends aur fluctuations** samajhne ke liye best hota hai.
4. Use hota hai:

   * 30-day moving sales total
   * 7-day rolling average temperature
   * Rolling revenue in past 12 months

---

### 🔹 **Real-Life Example:**

Maan lo aap ek e-commerce store ke daily sales dekh rahe ho (7-day rolling total):

| Day | Sales |                  Rolling Total (7 Days) |
| :-- | ----: | --------------------------------------: |
| 1   |   100 |                                     100 |
| 2   |   150 |                                     250 |
| 3   |   200 |                                     450 |
| 4   |   100 |                                     550 |
| 5   |   300 |                                     850 |
| 6   |   250 |                                    1100 |
| 7   |   400 |                                    1500 |
| 8   |   100 | (1500 - 100 (Day1) + 100 (Day8)) = 1500 |
| 9   |   200 | (1500 - 150 (Day2) + 200 (Day9)) = 1550 |

→ Har naye din ke saath window aage **roll** ho rahi hai, aur **oldest day drop** ho raha hai.

---

## 🔁 **Difference Summary Table**

| Feature             | Running Total                              | Rolling Total                                 |
| :------------------ | :----------------------------------------- | :-------------------------------------------- |
| **Meaning**         | Cumulative sum from start to current point | Sum within a fixed window (e.g. last 30 days) |
| **Old Data**        | Never dropped                              | Dropped when outside window                   |
| **Focus**           | Overall performance over time              | Short-term trend within recent period         |
| **Use Case**        | Lifetime sales, cumulative revenue         | Recent trends, moving averages                |
| **Data Dependency** | Depends on all past data                   | Depends only on recent “window” data          |

---

## 💡 **Example Use Cases:**

| Scenario                                    | Use Running Total | Use Rolling Total |
| :------------------------------------------ | :---------------- | :---------------- |
| Track total customers acquired since launch | ✅                 | ❌                 |
| See 30-day sales trend                      | ❌                 | ✅                 |
| Track total donations received over time    | ✅                 | ❌                 |
| Measure monthly performance fluctuation     | ❌                 | ✅                 |

---

Agar short mein bolen 👇

> 🔸 **Running Total:** Start se ab tak ka total (cumulative).
> 🔸 **Rolling Total:** Sirf ek fixed window ka total (purana data drop hota hai).

---

Aap chahein to main iska **visual graph (chart)** bhi bana du jisme Running aur Rolling Total ka difference clearly dikhai de?

*/
--==============================================================================================================================================================
																				--RUNNING TOTAL AND ROLLING TOTAL
																							--GREAT EXPLAINATION


--Theek hai — ab main **bilkul basic se, ekdum clear aur step-by-step** samjhata hoon.
--👉 Pehle sirf **Running Total**, uske baad **Rolling Total**. Don’t mix both.

-----

--# 🧮 PART 1: RUNNING TOTAL (Ekdum Clear Concept)

--## 🔹 Sabse simple definition:

--👉 **Running Total = shuru se ab tak ka total**

--Matlab:

--> “Ab tak jitna bhi hua hai, sab add karo — kuch bhi delete mat karo”

-----

--## 🔹 Real-life example (sabse easy)

--Socho tum daily paise kama rahe ho:

--| Day | Income |
--| --- | ------ |
--| 1   | 100    |
--| 2   | 200    |
--| 3   | 300    |

--### Running Total kaise banega?

--| Day | Income | Running Total |
--| --- | ------ | ------------- |
--| 1   | 100    | 100           |
--| 2   | 200    | 300           |
--| 3   | 300    | 600           |

-----

--## 🔹 Step-by-step samjho

--* Day 1 → bas 100 hai → total = 100
--* Day 2 → previous total (100) + 200 = 300
--* Day 3 → previous total (300) + 300 = 600

--👉 Har step pe:
--**Previous total + current value**

-----

--## 🔹 Important baat

--❗ Old data kabhi delete nahi hota

--* Day 3 pe bhi Day 1 ka data include hai
--* Day 100 pe bhi Day 1 ka data include rahega

-----

--## 🔹 Visual soch (best understanding)

--Socho ek bucket hai 🪣

--* Day 1 → 100 paani dala
--* Day 2 → aur 200 dala
--* Day 3 → aur 300 dala

--👉 Tum kabhi paani nikaal nahi rahe

--➡️ Isliye bucket bharte ja rahi hai
--➡️ Yehi Running Total hai

-----

--## 🔹 Kab use hota hai?

--* Total sales till date
--* Total users till now
--* Total profit till now

--👉 Matlab:
--**“Ab tak kitna ho chuka hai?”**

-----

--## 🔹 Ek line mein yaad rakho:

--👉 **Running Total = Accumulation (sirf add hota hai, kabhi minus nahi)**

-----

-----

--# 🔄 PART 2: ROLLING TOTAL (Ab isko alag samjho)

--## 🔹 Simple definition:

--👉 **Rolling Total = sirf last few values ka total**

--Matlab:

--> “Sirf recent data lo, purana hata do”

-----

--## 🔹 Same example (easy comparison)

--| Day | Income |
--| --- | ------ |
--| 1   | 100    |
--| 2   | 200    |
--| 3   | 300    |
--| 4   | 400    |
--| 5   | 500    |

--👉 Ab hum **3-day rolling total** nikaalenge

-----

--## 🔹 Rolling Total ka result

--| Day | Income | Rolling Total (last 3 days) |
--| --- | ------ | --------------------------- |
--| 1   | 100    | 100                         |
--| 2   | 200    | 300                         |
--| 3   | 300    | 600                         |
--| 4   | 400    | 900 (200+300+400)           |
--| 5   | 500    | 1200 (300+400+500)          |

-----

--## 🔹 Step-by-step samjho

--* Day 3 tak → sab include (kyunki 3 hi values hain)

--* Day 4 pe:

--  * Day 1 hata diya ❌
--  * Sirf Day 2,3,4 liya ✅

--* Day 5 pe:

--  * Day 2 hata diya ❌
--  * Sirf Day 3,4,5 liya ✅

-----

--## 🔹 Important baat

--❗ Old data REMOVE hota rehta hai

--👉 Isliye isko bolte hain:
--**Sliding / Moving Window**

-----

--## 🔹 Visual soch (best understanding)

--Socho ek window hai 🪟 jisme sirf 3 log aa sakte hain

--* Day 1 → [1]
--* Day 2 → [1,2]
--* Day 3 → [1,2,3]
--* Day 4 → [2,3,4] (1 bahar)
--* Day 5 → [3,4,5] (2 bahar)

--👉 Window slide ho rahi hai

-----

--## 🔹 Kab use hota hai?

--* Last 7 days sales
--* Last 30 days revenue
--* Moving average

--👉 Matlab:
--**“Recent performance kya hai?”**

-----

--## 🔹 Ek line mein yaad rakho:

--👉 **Rolling Total = Fixed window (purana hatao, naya add karo)**

-----

--# ⚡ FINAL DIFFERENCE (1 minute recap)

--| Concept       | Meaning                   |
--| ------------- | ------------------------- |
--| Running Total | Start se ab tak sab add   |
--| Rolling Total | Sirf recent data ka total |

-----

--# 🎯 SUPER SIMPLE MEMORY TRICK

--* 🪣 **Running Total = Bucket (sirf bhar raha hai)**
--* 🪟 **Rolling Total = Window (slide ho rahi hai)**

-----

--Agar ab bhi thoda doubt hai, bolo — main ek **SQL query + real dashboard example** se crystal clear kar dunga 👍
--==============================================================================================================================================================



--===================================================================================================
																				--ANALYTICAL USECASE
																					--MOVING AVERAGE
--===================================================================================================


----------------------------------------------------------------------------------------------
																						   --TASK-9
--CALCULATE THE MOVING AVERAGE OF SALES FOR EACH PRODUCT OVER TIME
----------------------------------------------------------------------------------------------
select 
OrderID,
productID,
OrderID,
Sales
from Sales.Orders


select
OrderID,
productID,
OrderDate,
Sales,
avg(Sales) over(partition by productID) avgByProduct,
avg(Sales) over(Partition by ProductID order by OrderDate) MovingAvg
from Sales.Orders


--------------------------------------------------------------------------------------------------------------------------------------
																											--TASK-10
--CALCULATE THE MOVING AVERAGE OF SALES FOR EACH PRODUCT OVER TIME, INCLUDING ONLY THE NEXT ORDER
--------------------------------------------------------------------------------------------------------------------------------------
--select
--OrderID,
--productID,
--OrderDate,
--Sales,
--avg(Sales) over(Partition by ProductID order by OrderDate) MovingAvg,
--avg(Sales) over(Partition by ProductID order by OrderDate rows between current row and 1 following) RollingAvg
--from Sales.Orders



--=============================================================================================================================================================
																								--RUNNING TOTAL 
																					--EXPLAINATION OF ABOVE QUERY


--Great — ab tumne **actual SQL example** diya hai, ab yahin se clarity aayegi. Step by step samajhte hain 👇

-----

--# 📊 Tumhari Query

--```sql
--select
--OrderID,
--productID,
--OrderDate,
--Sales,
--avg(Sales) over(partition by productID) avgByProduct,
--avg(Sales) over(Partition by ProductID order by OrderDate) MovingAvg
--from Sales.Orders
--```

-----

--# 🔍 Step 1: Pehle samjho kya kya calculate ho raha hai

--## 🟢 1. `avg(Sales) over(partition by productID) avgByProduct`

--👉 Iska matlab:

--* Har **productID ke liye ek fixed average**
--* Order ka koi role nahi (no order by)

--### Example (productID = 101)

--Sales values:

--```
--10, 20, 90, 20
--```

--👉 Average:

--```
--(10 + 20 + 90 + 20) / 4 = 35
--```

--➡️ Ye **har row pe same rahega (35)**

--📌 Ye:
--❌ Running total nahi hai
--❌ Rolling bhi nahi hai
--✅ **Simple group average hai**

-----

--## 🟢 2. `avg(Sales) over(partition by ProductID order by OrderDate) MovingAvg`

--👉 Ye important hai — yahin confusion hota hai

--### Ye kya kar raha hai?

--* Same product ke andar data ko **OrderDate ke order me arrange**
--* Aur **start se current row tak average nikal raha hai**

-----

--# ⚠️ IMPORTANT

--👉 Ye **Rolling Average nahi hai**

--👉 Ye actually:
--✅ **Running Average hai**

-----

--# 🧮 Chalo manually calculate karte hain (productID = 101)

--Data:

--| OrderDate | Sales |
--| --------- | ----- |
--| 1         | 10    |
--| 3         | 20    |
--| 8         | 90    |
--| 9         | 20    |

-----

--## Step-by-step MovingAvg:

--### Row 1:

--```
--10
--Avg = 10
--```

--### Row 2:

--```
--10 + 20 = 30
--Avg = 30 / 2 = 15
--```

--### Row 3:

--```
--10 + 20 + 90 = 120
--Avg = 120 / 3 = 40
--```

--### Row 4:

--```
--10 + 20 + 90 + 20 = 140
--Avg = 140 / 4 = 35
--```

-----

--## Final Result:

--| Sales | MovingAvg |
--| ----- | --------- |
--| 10    | 10        |
--| 20    | 15        |
--| 90    | 40        |
--| 20    | 35        |

-----

--# 💡 Ab main point samjho

--## ❗ Running concept kaise aa raha hai?

--👉 Is line ki wajah se:

--```sql
--order by OrderDate
--```

--➡️ SQL internally karta kya hai:

--* Row 1 → sirf uska data
--* Row 2 → row1 + row2
--* Row 3 → row1 + row2 + row3
--* Row 4 → sab

--👉 Matlab:
--**start se current row tak calculation**

-----

--# 🚨 Tumhare question ka direct answer

--## ❓ Running total konsa hai?

--👉 Tumhari query me:

--❌ **Running TOTAL (sum)** nahi hai
--✅ **Running AVERAGE hai (MovingAvg column)**

-----

--# 📌 Agar Running TOTAL chahiye hota

--Toh query aisi hoti:

--```sql
--sum(Sales) over(partition by productID order by OrderDate) RunningTotal
--```

--👉 Ye deta:

--| Sales | Running Total |
--| ----- | ------------- |
--| 10    | 10            |
--| 20    | 30            |
--| 90    | 120           |
--| 20    | 140           |

-----

--# 🔄 Rolling kahan hai?

--👉 Tumhari query me **rolling nahi hai**

--👉 Rolling tab hota jab window fix hoti:

--Example:

--```sql
--avg(Sales) over(
--  partition by productID 
--  order by OrderDate 
--  rows between 2 preceding and current row
--)
--```

--👉 Ye hota:
--**last 3 rows ka average (rolling)**

-----

--# 🎯 FINAL CLARITY

--| Column        | Type             |
--| ------------- | ---------------- |
--| avgByProduct  | Simple group avg |
--| MovingAvg     | Running Average  |
--| Running Total | ❌ present nahi   |
--| Rolling       | ❌ present nahi   |

-----

--# 💥 Ek line takeaway

--👉 `ORDER BY` inside `OVER()`
--= Running calculation (start → current)

--👉 `ROWS BETWEEN`
--= Rolling window

-----

--Agar chaho to main tumhare same table pe:
--✅ Running Total
--✅ Rolling Avg (3-day)
--✅ Output table

--poora bana ke dikha deta hoon — fir 100% crystal clear ho jayega 👍
--=============================================================================================================================================================



--==============================================================================================================================================================
																															--AGGREGATE WINDOW FUNCTION
																																			--SUMMARY
/*
1. AGGREGATE SET OF VALUES AND RETURNS THE SINGLE AGGREGATED VALUE

2. RULES-----|
					 1.|-----NUMBERS (ALL FUNCTIONS)
						 |-----ANY DATA TYPES ==> COUNT()
					 
					 2.ALL CLAUSES ARE OPTIONAL

3. USE CASES:
		1. OVERALL ANALYSIS
		2. TOTAL PER GROUPS ANALYSIS
		3. PART TO WHOLE ANALYSIS
		4. COMPARISON ANALYSIS--------AVERAGE
												|---------EXTREME: HIGHEST/LOWEST
		5. IDENTIFY DUPLICTES
		6. OUTLIER DETECTION
		7. RUNNING TOTAL
		8. ROLLING TOTAL
		9. MOVING AVERAGE
*/
--=============================================================================================================================================================


