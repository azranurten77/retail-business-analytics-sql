
-- =============================================
-- RETAIL BUSINESS ANALYTICS
-- 03 - CUSTOMER ANALYSIS
-- Database: RetailDB
-- =============================================

-- 1. TOP 5 CUSTOMERS BY SPENDING
-- Identify the highest-spending customers

SELECT TOP 5 c.CustomerID, c.FirstName + ' ' + c.LastName AS CustomerName, 
SUM(od.Quantity * od.UnitPrice) AS TotalSpent FROM Customers c INNER JOIN Orders o
ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od
ON o.OrderID = od.OrderID WHERE o.OrderStatus IN ('Completed', 'Shipped')
GROUP BY c.CustomerID, c.FirstName, c.LastName
ORDER BY TotalSpent DESC;

-- 2. REPEAT CUSTOMER ANALYSIS
-- Identify customers with more than one order

SELECT c.CustomerID, c.FirstName + ' ' + c.LastName AS CustomerName, COUNT(o.OrderID) AS OrderCount
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID WHERE o.OrderStatus IN ('Completed', 'Shipped')
GROUP BY c.CustomerID, c.FirstName, c.LastName HAVING COUNT(o.OrderID) > 1
ORDER BY OrderCount DESC;

-- 3. CUSTOMER ORDER SEGMENTATION
-- Classify customers as one-time or repeat customers

;WITH CustomerSegment AS
(SELECT o.CustomerID, COUNT(o.OrderID) AS OrderCount FROM Orders o 
WHERE o.OrderStatus IN ('Completed', 'Shipped') GROUP BY o.CustomerID),
CustomerTypes AS
(SELECT CustomerID,
CASE
WHEN OrderCount = 1 THEN 'One-time Customer'
WHEN OrderCount > 1 THEN 'Repeat Customer'
END AS CustomerType FROM CustomerSegment)
SELECT CustomerType, COUNT(*) AS CustomerCount FROM CustomerTypes GROUP BY CustomerType;

-- 4. CUSTOMER SPENDING SEGMENTATION
-- Classify customers based on total spending
-- Thresholds are used for exploratory analysis

;WITH SpendingTotal AS
( SELECT o.CustomerID, SUM(od.Quantity * od.UnitPrice) AS TotalSpend FROM OrderDetails od
INNER JOIN Orders o
ON od.OrderID = o.OrderID WHERE o.OrderStatus IN ('Completed', 'Shipped')
GROUP BY o.CustomerID),
CustomerSegment AS
(SELECT CustomerID,
 CASE
 WHEN TotalSpend < 100 THEN 'Low Spender'
 WHEN TotalSpend BETWEEN 100 AND 250 THEN 'Medium Spender'
 WHEN TotalSpend > 250 THEN 'High Spender'
 END AS CustomerSegment FROM SpendingTotal)
SELECT CustomerSegment, COUNT(*) AS CustomerCount FROM CustomerSegment GROUP BY CustomerSegment;
