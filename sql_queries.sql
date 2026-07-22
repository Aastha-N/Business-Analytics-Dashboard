
USE superstore;

-- 1. Display all records from Orders
SELECT * FROM Orders;

-- 2. Display all records from Customers
SELECT * FROM Customers;

-- 3. Display all records from Products
SELECT * FROM Products;

-- 4. Customer details with sales (INNER JOIN)
SELECT
    Orders.OrderID,
    Customers.CustomerName,
    Orders.Sales
FROM Orders
INNER JOIN Customers
ON Orders.CustomerID = Customers.CustomerID;

-- 5. Product details with sales
SELECT
    Orders.OrderID,
    Products.ProductName,
    Orders.Sales
FROM Orders
INNER JOIN Products
ON Orders.ProductID = Products.ProductID;

-- 6. Calculate Total Sales
SELECT
    SUM(Sales) AS Total_Sales
FROM Orders;

-- 7. Count Total Orders
SELECT
    COUNT(OrderID) AS Total_Orders
FROM Orders;

-- 8. Calculate Average Sales
SELECT
    AVG(Sales) AS Average_Sales
FROM Orders;

-- 9. Sales by Category
SELECT
    Products.Category,
    SUM(Orders.Sales) AS Total_Sales
FROM Orders
INNER JOIN Products
ON Orders.ProductID = Products.ProductID
GROUP BY Products.Category
ORDER BY Total_Sales DESC;

-- 10. Top 10 Products by Sales
SELECT
    Products.ProductName,
    SUM(Orders.Sales) AS Total_Sales
FROM Orders
INNER JOIN Products
ON Orders.ProductID = Products.ProductID
GROUP BY Products.ProductName
ORDER BY Total_Sales DESC
LIMIT 10;

-- 11. Sales by Customer
SELECT
    Customers.CustomerName,
    SUM(Orders.Sales) AS Total_Sales
FROM Orders
INNER JOIN Customers
ON Orders.CustomerID = Customers.CustomerID
GROUP BY Customers.CustomerName
ORDER BY Total_Sales DESC;