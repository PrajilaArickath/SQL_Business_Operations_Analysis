-- =====================================================
-- PROJECT: SQL – BUSINESS OPERATIONS PERFORMANCE ANALYSIS
-- SECTION: SQL AGGREGATIONS AND GROUPING
-- DATABASE: BusinessOperationsAnalysis
-- PURPOSE: Analysing business and operational performance
--          using aggregate functions and grouping techniques.
-- =====================================================

USE BusinessOperationsAnalysis;
GO

-- Business Question-1
-- What is the overall order performance of the company?

-- Functions Used: COUNT(), SUM(), AVG()

SELECT
    COUNT(OrderID) AS TotalOrders,
    SUM(OrderValue) AS TotalRevenue,
    AVG(OrderValue) AS AverageOrderValue
FROM Orders;

-- Business Question-2
-- What are the highest and lowest order values?

-- Functions Used: MAX(), MIN()

SELECT
    MAX(OrderValue) AS HighestOrderValue,
    MIN(OrderValue) AS LowestOrderValue
FROM Orders;

-- Business Question-3
-- How many orders has the company received from each region,and what is the total order value for each region?

-- Functions Used: COUNT(), SUM()
-- Clause Used: GROUP BY

SELECT
    Region,
    COUNT(OrderID) AS TotalOrders,
    SUM(OrderValue) AS TotalRevenue
FROM Orders
GROUP BY Region;

-- Business Question-4
-- What is the average order value in each region?

-- Functions Used: AVG()
-- Clause Used: GROUP BY

SELECT
    Region,
    AVG(OrderValue) AS AverageOrderValue
FROM Orders
GROUP BY Region;


-- Business Question-5
-- How many orders are in each order status within each region?

-- Function Used: COUNT()
-- Clauses Used: GROUP BY, ORDER BY

SELECT
    Region,
    OrderStatus,
    COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY
    Region,
    OrderStatus
ORDER BY
    Region,
    OrderStatus;


-- Business Question-6
-- Which regions have more than 120 orders?

-- Function Used: COUNT()
-- Clauses Used: GROUP BY, HAVING

SELECT
    Region,
    COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY Region
HAVING COUNT(OrderID) > 120;


-- Business Question-7
-- Which regions have more than 80 completed orders?

-- Function Used: COUNT()
-- Clauses Used: WHERE, GROUP BY, HAVING

SELECT
    Region,
    COUNT(OrderID) AS CompletedOrders
FROM Orders
WHERE OrderStatus = 'Completed'
GROUP BY Region
HAVING COUNT(OrderID) > 80;


-- Business Question-8
-- Which regions generate more than AED 850,000 in revenue?

-- Function Used: SUM()
-- Clauses Used: GROUP BY, HAVING

SELECT
    Region,
    SUM(OrderValue) AS TotalRevenue
FROM Orders
GROUP BY Region
HAVING SUM(OrderValue) > 850000
ORDER BY TotalRevenue DESC;

-- Business Question-9
-- How can the company classify orders based on their value?

-- Clause Used: CASE WHEN

SELECT
    OrderID,
    OrderValue,
    CASE
        WHEN OrderValue > 10000 THEN 'High Value'
        WHEN OrderValue >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS OrderCategory
FROM Orders;


USE BusinessOperationsAnalysis;
GO

-- Business Question-10
-- How many orders fall into each order value category,and what percentage of total orders does each category represent?

-- Functions Used: COUNT(), SUM()
-- Clauses Used: CASE WHEN, GROUP BY

SELECT
    CASE
        WHEN OrderValue > 10000 THEN 'High Value'
        WHEN OrderValue >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS OrderCategory,

    COUNT(OrderID) AS TotalOrders,

    CAST(
        COUNT(OrderID) * 100.0 /
        (SELECT COUNT(*) FROM Orders)
        AS DECIMAL(5,2)) AS OrderPercentage FROM Orders

GROUP BY
    CASE
        WHEN OrderValue > 10000 THEN 'High Value'
        WHEN OrderValue >= 5000 THEN 'Medium Value'
        ELSE 'Low Value' END;


-- Business Question-11
-- How many orders are Completed, Pending and Cancelled,and what is the total order value for each status?

-- Functions Used: SUM()
-- Clauses Used: CASE WHEN

SELECT
    SUM(CASE
        WHEN OrderStatus = 'Completed' THEN 1
        ELSE 0
    END) AS CompletedOrders,

    SUM(CASE
        WHEN OrderStatus = 'Pending' THEN 1
        ELSE 0
    END) AS PendingOrders,



    SUM(CASE
        WHEN OrderStatus = 'Cancelled' THEN 1
        ELSE 0
    END) AS CancelledOrders,

    SUM(CASE WHEN OrderStatus = 'Completed' THEN OrderValue
        ELSE 0
    END) AS CompletedOrderValue,

    SUM(CASE
        WHEN OrderStatus = 'Pending' THEN OrderValue
        ELSE 0
    END) AS PendingOrderValue,

    SUM(CASE
        WHEN OrderStatus = 'Cancelled' THEN OrderValue
        ELSE 0
    END) AS CancelledOrderValue FROM Orders;
 
-- Business Question-12
-- How many orders did the company receive each month,
-- and what was the total order value?

-- Functions Used: YEAR(), MONTH(), DATEFROMPARTS(), COUNT(), SUM()
-- Clauses Used: GROUP BY, ORDER BY

SELECT
    DATEFROMPARTS(YEAR(OrderDate), MONTH(OrderDate), 1) AS OrderMonth,
    COUNT(OrderID) AS TotalOrders,
    SUM(OrderValue) AS TotalRevenue
FROM Orders
GROUP BY
    YEAR(OrderDate),
    MONTH(OrderDate)
ORDER BY
    OrderMonth;


-- Business Question-13
-- What are the key order performance metrics for each region?

-- Functions Used: COUNT(), SUM(), AVG(), MAX(), MIN()
-- Clause Used: GROUP BY

SELECT
    Region,
    COUNT(OrderID) AS TotalOrders,
    SUM(OrderValue) AS TotalRevenue,
    AVG(OrderValue) AS AverageOrderValue,
    MAX(OrderValue) AS HighestOrderValue,
    MIN(OrderValue) AS LowestOrderValue
FROM Orders
GROUP BY Region
ORDER BY TotalRevenue DESC;


-- Business Question-14
-- Which regions have more than 120 orders
-- and generate more than AED 850,000 in total order value?

-- Functions Used: COUNT(), SUM()
-- Clauses Used: GROUP BY, HAVING, ORDER BY

SELECT
    Region,
    COUNT(OrderID) AS TotalOrders,
    SUM(OrderValue) AS TotalRevenue
FROM Orders
GROUP BY Region
HAVING
    COUNT(OrderID) > 120
    AND SUM(OrderValue) > 850000
ORDER BY TotalRevenue DESC;


-- Business Question-15
-- What is the overall business performance of each region,including total orders, total order value, average order value
-- and completed orders?

-- Functions Used: COUNT(), SUM(), AVG()
-- Clauses Used: CASE WHEN, GROUP BY, ORDER BY

SELECT
    Region,COUNT(OrderID) AS TotalOrders,
    SUM(OrderValue) AS TotalOrderValue,
    AVG(OrderValue) AS AverageOrderValue,

    SUM(CASE WHEN OrderStatus = 'Completed' THEN 1 ELSE 0
        END) AS CompletedOrders,

    SUM(CASE WHEN OrderStatus = 'Pending' THEN 1 ELSE 0
        END) AS PendingOrders,

    SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1
            ELSE 0 END) AS CancelledOrders

FROM Orders
GROUP BY Region
ORDER BY TotalOrderValue DESC;