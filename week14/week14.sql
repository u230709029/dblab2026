-- INSERT
SELECT * FROM company.categories;

-- Q1. Insert a new category called 'Electronics'.
INSERT INTO Categories (CategoryName, Description)
VALUES ('Electronic' , 'Electronic Devices');

SHOW CREATE TABLE CATEGORIES;

-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.
select * FROM suppliers;

INSERT INTO suppliers(supplierID, supplierName, contactName, Address, City, PostalCode, Country, Phone)
VALUES (31, 'Tech Supplies', 'null', 'null','null','null','Germany','null'); 

SELECT * FROM Suppliers WHERE SupplierID = 31;


-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.
SELECT * FROM Orders;
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, ShipperID )
VALUES ('10445', 
(SELECT CustomerID FROM Customers WHERE CustomerName = 'Alfreds Futterkiste'),
1, CURDATE(), 3);

SELECT * FROM Orders WHERE OrderID = 10445;


-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.

update customers
set country = 'Sweden'
where customerName = 'Around the Horn' AND customerID = 4;

select customerID, customerName, city, country
from customers where customerID = 4;


select customerID, customername, city, country from customers where customerid = 4; 


-- Q5. Increase the price of all products in the Dairy Products category by 100%.

Update products
set price = price * 2
where categoryID = (select categoryID from categories where CategoryName = 'Dairy Products');

select productid, productname, price from products where categoryid = 4; 

-- DELETE
-- Q6. Delete the category 'Electronics'.
set SQL_SAFE_UPDATES = 0;
delete from categories where categoryname = ('Electronics', 'Electronic');
select categoryname from categories;

-- Q7. Delete orders for CustomerID = 69.
SELECT CustomerID, CustomerName, City, Country
from customers where customerid = 69;
Select o.OrderID, o.OrderDate, COUNT(od.OrderDetailID) AS DetailRows
FROM Orders o
JOIN orderdetails od on od.OrderID = o.OrderID
WHERE o.CustomerID = 69
Group by o.OrderID, o.OrderDate;

DELETE od from OrderDetails od
JOIN Orders o on od.OrderID = o.OrderID
where o.customerID = 69;

delete from orders where customerid = 69;

delete from customers where customerid = 69;