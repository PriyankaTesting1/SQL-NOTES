
/* ==============================================================================
   SQL Joins 
-------------------------------------------------------------------------------
   This document provides an overview of SQL joins, which allow combining data
   from multiple tables to retrieve meaningful insights.

   Table of Contents:
     1. Basic Joins
        - INNER JOIN
        - LEFT JOIN
        - RIGHT JOIN
        - FULL JOIN
     2. Advanced Joins
        - LEFT ANTI JOIN
        - RIGHT ANTI JOIN
        - ALTERNATIVE INNER JOIN
        - FULL ANTI JOIN
        - CROSS JOIN
     3. Multiple Table Joins (4 Tables)
=================================================================================
*/

--This script will be completely based  on the joins of tables where we are going to use different joins and set funtions along with advanced joins

use MyDatabase

------------------------------------------------------------------------------------------------
																				--NO JOIN
/* RETRIEVE ALL DATA FROM CUSTOMERS AND ORDERS AS SEPARATE RESULTS */
------------------------------------------------------------------------------------------------
--select * from customers;
--select * from orders;


--=============================================================================
																			-- INNER JOIN
--=============================================================================

--------------------------------------------------------------------------------------------------------
--GET ALL CUSTOMERS ALONG WITH THEIR ORDERS, BUT ONLY FOR CUSTOMERS WHO HAVE PLACED AN ORDER
--------------------------------------------------------------------------------------------------------
--select * from customers
--inner join orders 
--on customers.id = orders.customer_id


-------------------------------------------------------------------------------------------
--BY DEFAULT THE JOIN IS INNER JOIN IF YOU DONT SPECIFY ITS INNER JOIN
-------------------------------------------------------------------------------------------
--select * from customers 
--join orders 
--on id = customer_id


-----------------------------------------------------------------------------
--SPECIFYING PARTICULAR COLUMNS AFTER JOINING THE TABLES
-----------------------------------------------------------------------------
--select id, first_name, order_id, order_date
--from customers inner join orders 
--on id = customer_id


---------------------------------------------------------------------------------------------------------
--IF YOU FOUND THAT THE NAME OF THE COLUMNS FROM THE TWO DIFFERENT TABLES ARE SAME AND THEY ARE MAKING IT CONFUSING FOR SQL TO UNDERSTAND FROM WHICH TABLE IT HAS TO TAKE THE COLUMN THEN USED A.COLUMN_NAME
---------------------------------------------------------------------------------------------------------
--select
--	customers.id,
--	customers.first_name,
--	orders.order_id,
--	orders.order_date
--from customers inner join orders
--on customers.id = orders.customer_id


-------------------------------------------------------------------------------------------
--WE CAN USE ALIAS AS WELL TO MINIMISE THE REPETITION OF LONG NAMES
--Get all customers along with their orders, 
--but only for customers who have placed an order
-------------------------------------------------------------------------------------------
--select 
--	c.id,
--	c.first_name,
--	o.order_id,
--	o.order_date
--from customers as c 
--inner join orders as o
--on c.id = o.customer_id

--select * from customers
--select * from orders


--=============================================================================
																			-- LEFT JOIN
--=============================================================================


--------------------------------------------------------------------------------------------------------
--GET ALL CUSTOMERS ALONG WITH THEIR ORDERS, INCLUDING THOSE WITHOUT ORDERS 
--------------------------------------------------------------------------------------------------------
--select * from customers
--select * from orders

--select
--	c.id,
--	c.first_name,
--	o.customer_id,
--	o.order_date
--from customers as c left join orders as o
----on id=customer_id
--on c.id = o.customer_id


--=============================================================================
																			-- RIGHT JOIN
--=============================================================================

----------------------------------------------------------------------------------------------------------
--GET ALL CUSTOMERS ALONG WITH THEIR ORDERS, INCLUDING ORDERS WITHOUT MATCHING CUSTOMERS
----------------------------------------------------------------------------------------------------------
--select * from customers
--select * from orders


--select * from customers
--right join orders
--on customers.id = orders.customer_id


--SELECT
--    c.id,
--    c.first_name,
--    o.order_id,
--    o.customer_id,
--    o.sales
--FROM customers AS c 
--RIGHT JOIN orders AS o 
--ON c.id = o.customer_id


--=============================================================================
							-- ALTERNATIVE TO "RIGHT" JOIN USING "LEFT" JOIN
--=============================================================================

-----------------------------------------------------------------------------------------------------------
--GET ALL CUSTOMERS ALONG WITH THEIR ORDERS, INCLUDING ORDERS WITHOUT MATCHING CUSTOMERS
-----------------------------------------------------------------------------------------------------------
--select * from orders
--left join customers
--on customers.id = orders.customer_id


--select 
	--	c.id,
	--	c.first_name,
	--	o.order_id,
	--	o.sales
--from orders as o
--left join customers as c
--on c.id = o.customer_id


--=============================================================================
																			-- FULL JOIN
--=============================================================================
--select * from customers
--select * from orders


----------------------------------------------------------------------------------
-- GET ALL CUSTOMERS AND ALL ORDERS, EVEN IF THERE’S NO MATCH 
----------------------------------------------------------------------------------
--select * from customers
--full join orders
--on id = customer_id

--select * from orders
--full join customers
--on id = customer_id

--select 
--		c.id,
--		c.first_name,
--		o.order_id,
--		o.sales
--from customers as c
--full join orders as o
--on c.id = o.customer_id


/* ============================================================================== 
																		 ADVANCED JOINS
=============================================================================== */

--select * from customers
--select * from orders

-----------------------------------------------------------------------------------------
-- LEFT ANTI JOIN
/* GET ALL CUSTOMERS WHO HAVEN'T PLACED ANY ORDER */
-----------------------------------------------------------------------------------------
--select *
--from customers c
--left join orders o
--on c.id = o.customer_id
--where o.customer_id is null


----------------------------------------------------------------------------------------------------------
-- RIGHT ANTI JOIN
/* GET ALL ORDERS WITHOUT MATCHING CUSTOMERS */
--BOTH THE CODES USING LEFT AND RIGHT ANTI JOINS WILL GIVE YOU THE SAME OUTPUT
----------------------------------------------------------------------------------------------------------
--select * 
--from customers as c 
--right join orders as o
--on o.customer_id = c.id
--where c.id is null


-----------------------------------------------------------------------
-- Alternative to RIGHT ANTI JOIN using LEFT JOIN
/* GET ALL ORDERS WITHOUT MATCHING CUSTOMERS */
-----------------------------------------------------------------------
--select * from orders
--left join customers
--on id = customer_id
--where id is null


----------------------------------------------------------------------------------------------------------
-- FULL ANTI JOIN
/* Find customers without orders and orders without customers */
----------------------------------------------------------------------------------------------------------
--select * from customers
--select * from orders

--select * from customers
--full join orders 
--on id = customer_id
--where id is null or customer_id is null

--select * 
--from customers as c 
--left join orders as o
--on c.id = o.customer_id
--where o.customer_id is not null

-- select * from customers
-- cross join orders


--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
--https://www.youtube.com/watch?v=px1oFrvNSz4
--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

