																							
																					--AGGREGATE FUNCTIONS

--1. Aggregate functions accept multiple rows as an input and output of aggregation function usually is one single value

--2.COUNT ==> evalutate the number of rows in our table
--3.SUM ==> It will summarize all the sales (integer content) and return the total sales at the end
--4.AVG ==> Summarize all the values and divide it by number of values
--5.MAX ==> It will go and start searching for the highest value
--6.MIN ==> It will start seaching the lowest value present all the rows traversed


--=====================================================================================================

																												 --TASK-1

--FIND THE TOTAL NUMBER OF CUSTOMERS
--FIND THE TOTAL SALES OF ALL ORDERS
--FIND THE AVERAGE SALES OF ALL ORDERS
--FIND THE HIGHEST SALES AMONG All THE CUSTOMERS
--FIND THE LOWEST SALES AMONG ALL THE CUSTOMERS


use MyDatabase
select * from orders

select
--customer_id,
count(*) as Total_nr_customers,
sum(Sales) as Total_sales,
avg(Sales) as Avg_sales,
max(Sales) as Highest_sales,
min(Sales) as Lowest_sales
from Orders
--group by customer_id


--========================================================================================================


