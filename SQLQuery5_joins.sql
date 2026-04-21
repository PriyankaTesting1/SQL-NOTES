--Advanced sql queries (Sales DB)

/* Task: Using SalesDB, Retrieve a list of all orders, along with the related customer, product, 
   and employee details. For each order, display:
   - Order ID
   - Customer's name
   - Product name
   - Sales amount
   - Product price
   - Salesperson's name */

use SalesDB

select * from Sales.Customers
select * from Sales.employees
select * from Sales.Orders
select * from Sales.OrdersArchive
select * from Sales.Products

select 
	o.OrderID as OrderId,
	o.Sales as SalesQuantity,
	c.firstname as CustomerFirstName,
	c.lastname as CustomerLastName,
	p.Product as ProductName,
	P.Price as ProductPrice,
	e.firstname as EmployeeFirstName, 
	e.lastname as EmployeeLastName
from Sales.Orders as o
left join Sales.Customers as c
on c.CustomerID = o.CustomerID
left join Sales.Products as p
on o.ProductID = p.ProductID
left join Sales.Employees as e
on o.SalesPersonID = e.EmployeeID