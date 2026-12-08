
-- =============================================
-- RETAIL BUSINESS ANALYTICS
-- 01 - SALES ANALYSIS
-- Database: RetailDB
-- =============================================
-- 1. ORDER STATUS ANALYSIS
-- Count orders by status (excluding Cancelled)

SELECT OrderStatus, COUNT(*) AS OrderCount FROM Orders
WHERE OrderStatus NOT IN ('Cancelled')
GROUP BY OrderStatus;

-- 2. CATEGORY REVENUE ANALYSIS
-- Revenue from Completed and Shipped orders

SELECT p.Category, SUM(od.Quantity * od.UnitPrice) AS RealizedRevenue
FROM OrderDetails od INNER JOIN Orders o
ON od.OrderID = o.OrderID INNER JOIN Products p
ON od.ProductID = p.ProductID WHERE o.OrderStatus IN ('Completed', 'Shipped')
GROUP BY p.Category ORDER BY RealizedRevenue DESC;

-- 3. MONTHLY REVENUE ANALYSIS
-- Monthly revenue from Completed and Shipped orders

SELECT MONTH(o.OrderDate) AS MonthlySale, YEAR(o.OrderDate) AS YearSale, 
SUM(od.Quantity * od.UnitPrice) AS TotalRevenue FROM Orders o
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
WHERE o.OrderStatus IN ('Completed', 'Shipped')
GROUP BY MONTH(o.OrderDate), YEAR(o.OrderDate)
ORDER BY YearSale ASC, MonthlySale ASC;

-- 4. MONTHLY SALES QUANTITY
-- Total quantity sold per month

SELECT MONTH(o.OrderDate) AS MonthlySale,YEAR(o.OrderDate) AS YearSale,SUM(od.Quantity) AS TotalQuantity
FROM Orders o INNER JOIN OrderDetails od
ON o.OrderID = od.OrderID WHERE o.OrderStatus IN ('Completed', 'Shipped')
GROUP BY MONTH(o.OrderDate),YEAR(o.OrderDate)
ORDER BY YearSale ASC, MonthlySale ASC;

-- 5. MONTHLY AVERAGE SELLING PRICE
-- Weighted average selling price per unit

SELECT MONTH(o.OrderDate) AS MonthlySale, YEAR(o.OrderDate) AS YearSale,
 SUM(od.Quantity * od.UnitPrice) * 1.0 / SUM(od.Quantity) AS AverageSellingPrice
FROM Orders o INNER JOIN OrderDetails od
ON o.OrderID = od.OrderID WHERE o.OrderStatus IN ('Completed', 'Shipped')
GROUP BY MONTH(o.OrderDate), YEAR(o.OrderDate)
ORDER BY YearSale ASC, MonthlySale ASC;
