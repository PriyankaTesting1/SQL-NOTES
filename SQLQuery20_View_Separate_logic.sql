
																				--1. THIS WILL MAKE THE VIEW IN DBO
																				

--CREATE VIEW V_Monthly_Summary AS (
--		select
--		datetrunc(Month, OrderDate) OrderMonth,
--		sum(Sales) TotalSales,
--		count(OrderID) TotalOrders,
--		sum(quantity) TotalQuantities
--		from Sales.Orders
--		group by datetrunc(Month,OrderDate)
--);


--DROP VIEW V_Monthly_Summary


--select
--*
--from INFORMATION_SCHEMA.views
--where table_name = 'V_Monthly_Summary'



																			--2. THIS WILL MAKE DB INSIDE OUR SCHEMA


--CREATE VIEW Sales.V_Monthly_Summary AS (
--		select
--		datetrunc(Month, OrderDate) OrderMonth,
--		sum(Sales) TotalSales,
--		Count(OrderID) TotalOrders,
--		sum(quantity) TotalQuantities
--		from Sales.Orders
--		group by datetrunc(month, OrderDate)
--)	

-------------------------------------------------------------------------------------------------------------------------------------------------------
											--3. UPDATE THE VIEW WITHOUT DROP, IN A SINGLE GO THEN WE HAVE TO USE T-SQL

--OBJECT_ID('Sales.V_Monthly_Summary2', 'V')
--Ye check karta hai ki database me Sales.V_Monthly_Summary2 view exist karta hai ya nahi
--'V' ka matlab hai View type
--IS NOT NULL
--Agar result NULL nahi hai → matlab view exist karta hai
--DROP VIEW Sales.V_Monthly_Summary2
--Agar view exist karta hai → usko delete kar do
--Ye step important hai, warna CREATE VIEW run karne par error aa jayega (view already exists)


--Ek simple analogy:
--Socho tumhare paas ek drawer hai jisme tumne ek file rakhi hai:
--Tumhe same name ki nayi file rakhni hai
--Pehle tum check karte ho: "Kya purani file drawer me hai?"
--Agar haan → purani file nikal do (DROP)
--Ab tum safely nayi file rakh sakte ho (CREATE VIEW)


If Object_ID ('Sales.V_Monthly_Summary2', 'V') IS NOT NULL
	DROP VIEW Sales.V_Monthly_Summary2;
GO
	Create View Sales.V_Monthly_Summary2 as 
	(
		select
		Datetrunc(Month, OrderDate) OrderMonth,
		Sum(Sales) TotalSales,
		Count(OrderID) TotalOrders,
		sum(Quantity) TotalQuantities
		from Sales.Orders
		group by datetrunc(month, OrderDate)
	)

