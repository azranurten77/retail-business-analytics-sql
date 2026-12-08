
-- =============================================
-- RETAIL BUSINESS ANALYTICS
-- 04 - ADVANCED SQL ANALYSIS
-- Database: RetailDB
-- =============================================

-- 1. CTE: CUSTOMERS SPENDING ABOVE AVERAGE
-- Identify customers whose spending is above
-- the average customer spending

;WITH CustomerSpending AS
(SELECT o.CustomerID, SUM(od.Quantity * od.UnitPrice) AS TotalSpend FROM OrderDetails od
INNER JOIN Orders o
ON od.OrderID = o.OrderID WHERE o.OrderStatus IN ('Completed', 'Shipped') GROUP BY o.CustomerID)
SELECT CustomerID, TotalSpend FROM CustomerSpending
WHERE TotalSpend >
( SELECT AVG(TotalSpend) FROM CustomerSpending)
ORDER BY TotalSpend DESC;

-- 2. SUBQUERY: PRODUCTS ABOVE AVERAGE PRICE
-- Find products priced above the average product price

SELECT ProductName, UnitPrice FROM Products
WHERE UnitPrice >
(SELECT AVG(UnitPrice) FROM Products) ORDER BY UnitPrice DESC;

-- 3. IN SUBQUERY: CUSTOMERS WITH COMPLETED ORDERS
-- Identify customers who have at least one completed order

SELECT c.CustomerID, c.FirstName, c.LastName FROM Customers c
WHERE c.CustomerID IN
(SELECT o.CustomerID FROM Orders o WHERE o.OrderStatus = 'Completed');

-- 4. WINDOW FUNCTION: CUSTOMER SPENDING RANK
-- Rank customers according to their total spending

;WITH CustomerSpending AS
(SELECT o.CustomerID, SUM(od.Quantity * od.UnitPrice) AS TotalSpend FROM OrderDetails od
INNER JOIN Orders o
ON od.OrderID = o.OrderID WHERE o.OrderStatus IN ('Completed', 'Shipped') GROUP BY o.CustomerID)
SELECT CustomerID, TotalSpend, RANK() OVER ( ORDER BY TotalSpend DESC) AS CustomerRank
FROM CustomerSpending ORDER BY CustomerRank;

-- 5. WINDOW FUNCTION: TOP PRODUCT IN EACH CATEGORY
-- Rank products within each category by sales quantity

;WITH ProductSales AS(SELECT p.Category, p.ProductName,SUM(od.Quantity) AS TotalQuantity FROM Products p
INNER JOIN OrderDetails od
ON p.ProductID = od.ProductID 
INNER JOIN Orders o
ON od.OrderID = o.OrderID WHERE o.OrderStatus IN ('Completed', 'Shipped')
GROUP BY p.Category, p.ProductName),
RankedProducts AS
(SELECT Category, ProductName, TotalQuantity, ROW_NUMBER() OVER ( PARTITION BY Category ORDER BY TotalQuantity DESC) AS ProductRank
FROM ProductSales)
SELECT Category, ProductName, TotalQuantity, ProductRank FROM RankedProducts
WHERE ProductRank = 1
ORDER BY Category;
