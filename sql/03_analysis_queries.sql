USE SalesAnalytics;
GO

-- 1. Order-level sales, cost, profit, and payment balance
WITH OrderSales AS (
    SELECT
        o.OrderID,
        o.OrderDate,
        c.CustomerName,
        c.Segment,
        r.RegionName,
        o.OrderStatus,
        SUM(od.Quantity * p.UnitPrice * (1 - od.DiscountRate)) AS Revenue,
        SUM(od.Quantity * p.UnitCost) AS Cost,
        SUM(od.Quantity * p.UnitPrice * (1 - od.DiscountRate)) - SUM(od.Quantity * p.UnitCost) AS Profit
    FROM dbo.Orders o
    JOIN dbo.Customers c ON o.CustomerID = c.CustomerID
    JOIN dbo.Regions r ON o.RegionID = r.RegionID
    JOIN dbo.OrderDetails od ON o.OrderID = od.OrderID
    JOIN dbo.Products p ON od.ProductID = p.ProductID
    GROUP BY o.OrderID, o.OrderDate, c.CustomerName, c.Segment, r.RegionName, o.OrderStatus
),
OrderPayments AS (
    SELECT
        OrderID,
        SUM(PaymentAmount) AS PaidAmount
    FROM dbo.Payments
    GROUP BY OrderID
)
SELECT
    os.*,
    COALESCE(op.PaidAmount, 0) AS PaidAmount,
    os.Revenue - COALESCE(op.PaidAmount, 0) AS OutstandingAmount
FROM OrderSales os
LEFT JOIN OrderPayments op ON os.OrderID = op.OrderID
ORDER BY os.OrderDate;

-- 2. Monthly revenue and profit
SELECT
    FORMAT(o.OrderDate, 'yyyy-MM') AS SalesMonth,
    SUM(od.Quantity * p.UnitPrice * (1 - od.DiscountRate)) AS Revenue,
    SUM(od.Quantity * p.UnitPrice * (1 - od.DiscountRate)) - SUM(od.Quantity * p.UnitCost) AS Profit,
    SUM(od.Quantity) AS QuantitySold
FROM dbo.Orders o
JOIN dbo.OrderDetails od ON o.OrderID = od.OrderID
JOIN dbo.Products p ON od.ProductID = p.ProductID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY FORMAT(o.OrderDate, 'yyyy-MM')
ORDER BY SalesMonth;

-- 3. Top products by revenue
SELECT
    p.ProductName,
    p.Category,
    SUM(od.Quantity) AS QuantitySold,
    SUM(od.Quantity * p.UnitPrice * (1 - od.DiscountRate)) AS Revenue,
    SUM(od.Quantity * p.UnitPrice * (1 - od.DiscountRate)) - SUM(od.Quantity * p.UnitCost) AS Profit
FROM dbo.OrderDetails od
JOIN dbo.Products p ON od.ProductID = p.ProductID
JOIN dbo.Orders o ON od.OrderID = o.OrderID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY p.ProductName, p.Category
ORDER BY Revenue DESC;

-- 4. Revenue by customer
SELECT
    c.CustomerName,
    c.Segment,
    COUNT(DISTINCT o.OrderID) AS TotalOrders,
    SUM(od.Quantity * p.UnitPrice * (1 - od.DiscountRate)) AS Revenue
FROM dbo.Customers c
JOIN dbo.Orders o ON c.CustomerID = o.CustomerID
JOIN dbo.OrderDetails od ON o.OrderID = od.OrderID
JOIN dbo.Products p ON od.ProductID = p.ProductID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY c.CustomerName, c.Segment
ORDER BY Revenue DESC;

-- 5. Revenue by region
SELECT
    r.RegionName,
    r.SalesManager,
    SUM(od.Quantity * p.UnitPrice * (1 - od.DiscountRate)) AS Revenue,
    SUM(od.Quantity * p.UnitPrice * (1 - od.DiscountRate)) - SUM(od.Quantity * p.UnitCost) AS Profit
FROM dbo.Regions r
JOIN dbo.Orders o ON r.RegionID = o.RegionID
JOIN dbo.OrderDetails od ON o.OrderID = od.OrderID
JOIN dbo.Products p ON od.ProductID = p.ProductID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY r.RegionName, r.SalesManager
ORDER BY Revenue DESC;

