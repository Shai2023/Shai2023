-- SHAMS Coffee Beans Store — illustrative SQL practice queries
-- Reconstructed from the project report's documented query topics.
-- These are not claimed to be the original SHAMS_Group8_SQL_Queries_v6.sql.
USE shamsstore;

-- 1. List all products
SELECT * FROM Products ORDER BY Name;

-- 2. Products in a selected category
SELECT ProductID, Name, Price, StockQuantity
FROM Products
WHERE Category = 'Coffee'
ORDER BY Price;

-- 3. Products with low stock
SELECT ProductID, Name, StockQuantity
FROM Products
WHERE StockQuantity < 10
ORDER BY StockQuantity;

-- 4. Find a customer by email
SELECT CustomerID, Name, Email, Phone
FROM Customers
WHERE Email LIKE '%@example.com';

-- 5. Orders with customer details
SELECT o.OrderID, o.OrderDate, c.Name AS CustomerName
FROM Orders o
INNER JOIN Customers c ON c.CustomerID = o.CustomerID
ORDER BY o.OrderDate DESC;

-- 6. Order line details
SELECT oi.OrderID, p.Name AS ProductName, oi.Quantity, oi.UnitPrice,
       oi.Quantity * oi.UnitPrice AS LineTotal
FROM OrderItems oi
INNER JOIN Products p ON p.ProductID = oi.ProductID
ORDER BY oi.OrderID;

-- 7. Order totals, including orders without items
SELECT * FROM OrderTotals ORDER BY OrderDate DESC;

-- 8. Total sales by customer
SELECT c.CustomerID, c.Name, COALESCE(SUM(oi.Quantity * oi.UnitPrice), 0) AS TotalSpent
FROM Customers c
LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
LEFT JOIN OrderItems oi ON oi.OrderID = o.OrderID
GROUP BY c.CustomerID, c.Name
ORDER BY TotalSpent DESC;

-- 9. Orders with totals above a chosen threshold
SELECT OrderID, CustomerID, TotalAmount
FROM OrderTotals
WHERE TotalAmount > 100
ORDER BY TotalAmount DESC;

-- 10. Average product price by category
SELECT Category, AVG(Price) AS AveragePrice, COUNT(*) AS ProductCount
FROM Products
GROUP BY Category
HAVING COUNT(*) >= 1;

-- 11. Products that have never been ordered
SELECT p.ProductID, p.Name
FROM Products p
LEFT JOIN OrderItems oi ON oi.ProductID = p.ProductID
WHERE oi.OrderItemID IS NULL;

-- 12. Most frequently ordered products
SELECT p.ProductID, p.Name, SUM(oi.Quantity) AS UnitsSold
FROM Products p
INNER JOIN OrderItems oi ON oi.ProductID = p.ProductID
GROUP BY p.ProductID, p.Name
ORDER BY UnitsSold DESC;

-- 13. Orders and payment status
SELECT o.OrderID, o.OrderDate, pay.PaymentMethod, pay.PaymentStatus
FROM Orders o
LEFT JOIN Payments pay ON pay.OrderID = o.OrderID
ORDER BY o.OrderDate DESC;

-- 14. Orders and shipment status
SELECT o.OrderID, s.ShipmentDate, s.ShippingStatus, s.ShippingAddress
FROM Orders o
LEFT JOIN Shipments s ON s.OrderID = o.OrderID
ORDER BY o.OrderDate DESC;

-- 15. Transaction example: reserve stock for a test order item.
-- Replace the ProductID and quantity with valid values before running.
-- ROLLBACK intentionally cancels the demonstration update.
START TRANSACTION;
UPDATE Products
SET StockQuantity = StockQuantity - 1
WHERE ProductID = -1 AND StockQuantity >= 1;
ROLLBACK;

-- 16. Safe update example: change a product description by ID.
-- Replace -1 with a real ProductID and inspect the row before committing.
START TRANSACTION;
UPDATE Products
SET Description = 'Updated description'
WHERE ProductID = -1;
ROLLBACK;
