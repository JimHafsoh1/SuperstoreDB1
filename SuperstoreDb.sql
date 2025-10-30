/*Practice Questions Using the superstoreDB Dataset


List all orders placed in the year 2020.

Retrieve all unique customer names from the Customers table.

Display all orders with a discount greater than 0.2.

Find the top 10 most expensive products by Sales

List all distinct regions available in the dataset.

Retrieve the first 10 orders sorted by OrderDate (oldest to newest).

Show all orders where the sales value is greater than 500.

Find the total number of orders placed by each customer.

Calculate total sales and total profit for each region.

List the top 5 most sold products (by quantity).

Find customers who placed more than 3 orders.

Retrieve the top 3 regions with the highest total sales.

Calculate the total sales per month for 2013 .

Determine the month with the highest overall sales.

List the top 5 customers with the highest total sale

Create a summary report showing sales, profit, and number of orders by category and region

Find the year-over-year growth in total sales.
 */

Select*
From Customer

--Checking for Duplicate
Select*,
      count(*) as Duplicate_count
      from Customer
      Group by firstname,LastName, City, Country, Phone, Customer.id
      Having Count (*) >1

Select*
From OrderItem

Select Sum (Quantity)
From OrderItem
--Cleaning the Orderitem Table
--Checking for Duplicates
Select*,
Count (*) as Duplicate_count
From Orderitem
Group by id, Orderid, ProductId, UnitPrice, Quantity
Having Count (*) >1
-- Checking for Null
Select Quantity
From OrderItem
Where  Quantity is null

Select*
From [Order]
--Checking for Null in order Table

Select*
from [Order]
Where Id is Null
--- Checking for Duplicate in the Order Table

Select*,
Count (*) as Duplicate_Count
From [Order]
Group by OrderNumber, CustomerId, TotalAmount, OrderDate,Id
Having Count(*) > 1

Select*
From Product
---Checking for Duplicate For Product Table
Select *,
Count (*) as DuplicateCount
From Product
Group by Id, ProductName, SupplierId, UnitPrice,Package, IsDiscontinued
Having Count (*) >1

Select*
From Supplier

--Altering the Supplier Table
Alter Table Supplier
Drop Column ContactTitle

/*Question 1
List all orders placed in the year 2020.*/

Select *
From[Order]
Where OrderDate >= '2012-01-01'
  AND OrderDate < '2013-01-01'

  /* Question 2
  Retrieve all unique customer names from the Customers table*/

  Select*
  From Customer

 --In order to retreive Customer unique names from Customer Table I have to Join both firstname and last name together in the customer Table

  Alter Table Customer
  Add FullName Varchar (50)
  Update  Customer
  Set FullName = FirstName+ ' '+LastName

  --Retrieve unique Name
  Select Distinct FullName
  From Customer

  /* Question 3
  --Find the top 10 most expensive products by Sales.
.*/

-- To do this , i will first calculate the sales by Mutiplying the Unitprice and Quanty of the Orderitem Table as well as Join the orderitem Table and Product Table to get the most expensive Product
Select Top 10
Product.ProductName,Sum(OrderItem.UnitPrice* OrderItem.Quantity) As Sales, OrderItem.ProductId
From OrderItem
Join Product on OrderItem.ProductId =Product.Id
Group By Product.ProductName, OrderItem.ProductId
Order By Sales Desc

/* Question 4
List all distinct regions available in the dataset.*/
-- No Region Table , Therby would have to create one
Select Distinct ( Country), Region
From Customer
Group By Country, Region
--Add Region Column
Alter Table Customer
Add  Region Varchar (50)

--Update the newly Added Column
Update Customer
Set Region =Case
When  Country In ( 'Canada','USA''Mexico') then 'North America'
When Country In  ('Argentina','Brazil','Venezuela') then 'South America'
When  Country In ('Italy','Portugal', 'Spain') Then 'Southern Europe'
When Country In  ( 'Denmark', 'Finland','Norway','Sweden') Then 'Northern Europe'
When Country In ( ' Poland') Then 'Eastern Europe'
Else 'Western Europe'
End

--Distinct Of Region
Select Distinct( Region)
From Customer

/* Question 5
Retrieve the first 10 orders sorted by OrderDate (oldest to newest).*/
Select Top 10 OrderDate
From [Order]

/* Question 6
Show all orders where the sales value is greater than 500*/

Select *
From [Order]
Where TotalAmount >= 500
Order By TotalAmount Asc

/*Question 7
Find the total number of orders placed by each customer.’*/

SELECT O.CustomerId,FullName,
       COUNT(DISTINCT OI.OrderId) AS TotalOrders
FROM OrderItem OI
JOIN [Order] O ON OI.OrderId = O.Id
Join Customer C On  O.CustomerId = C.Id
GROUP BY O.CustomerId, FullName

/* Question 8
Calculate total sales and total profit for each region*/

Select Sum( TotalAmount) as Total_Sales, Region
From [Order] O
Join Customer C On O.CustomerId = C.Id
Group By Region

/*Question 9
List the top 5 most sold products (by quantity).*/
Select Sum (Quantity) as Total_Quantity, ProductName
From OrderItem I
Join Product P On I.ProductId = P.Id 
Group By ProductName
Order By Total_Quantity Desc

/* Question 9
Find customers who placed more than 3 orders*/
SELECT O.CustomerId,FullName,
       COUNT(DISTINCT OI.OrderId) AS TotalOrders
FROM OrderItem OI
JOIN [Order] O ON OI.OrderId = O.Id
Join Customer C On  O.CustomerId = C.Id
GROUP BY O.CustomerId, FullName
Having Count(DISTINCT OI.OrderId) > 3

/* Question 10
Retrieve the top 3 regions with the highest total sales*/

Select Top 3
Sum( TotalAmount) as Total_Sales, Region
From [Order] O
Join Customer C On O.CustomerId = C.Id
Group By Region
Order By Total_Sales Desc

/* Question 11
Calculate the total sales per month for 2013*/
SELECT 
    YEAR(OrderDate) AS Year,
    MONTH(OrderDate) AS Month,
    SUM(TotalAmount) AS TotalSales
FROM [Order]
WHERE YEAR(OrderDate) = 2013
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY Month;
Select Year( OrderDate) as Year , Month ( OrderDate ) as Month, Sum(TotalAmount) as Total_Sales
From [Order]
Where Year( OrderDate) = 2012
Group By Year ( OrderDate), Month ( OrderDate)

/* Question 12
Determine the month with the highest overall sales*/

Select Month ( OrderDate) as Month, Sum ( TotalAmount) as Total_Sales
from [Order]
Group By Month(OrderDate)
Order By Total_Sales Desc

/* Question 13
List the top 5 customers with the highest total sale*/

Select Top 5
CustomerId, TotalAmount
From [Order]
Order By TotalAmount Desc

/* Question 14
Find the year-over-year growth in total sales */

 With YearlySales
  As (Select 
 Year( OrderDate) as Year, Sum(TotalAmount) as Total_Sales
From [Order]
Group By Year( OrderDate))
SELECT 
    a.Year,
    a.Total_Sales,
    ((a.Total_Sales - b.Total_Sales) / b.Total_Sales) * 100 AS YoYGrowthPercent
FROM YearlySales a
LEFT JOIN YearlySales b
    ON a.Year = b.Year + 1
ORDER BY a.Year;




