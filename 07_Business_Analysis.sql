
-- =====================================================
-- PROJECT: SQL – BUSINESS OPERATIONS PERFORMANCE ANALYSIS
-- SECTION: BUSINESS ANALYSIS
-- DATABASE: BusinessOperationsAnalysis
-- PURPOSE: Analysing business performance and generating
--          actionable insights for management.
-- =====================================================

USE BusinessOperationsAnalysis;
GO


-- =====================================================
-- QUERY 1: OVERALL BUSINESS PERFORMANCE
-- =====================================================

-- Business Question:
-- What is the overall order performance of the business?

-- Functions Used:
-- COUNT(), SUM(), AVG(), CASE, NULLIF(), CAST()

-- Clauses Used:
-- SELECT, FROM

-- Query Type:
-- Business Analysis
-- Overall Performance Analysis
-- KPI Analysis

SELECT
    COUNT(OrderID) AS TotalOrders,

    SUM(OrderValue) AS TotalRevenue,

    CAST(AVG(OrderValue) AS DECIMAL(12,2))
        AS AverageOrderValue,

    SUM(CASE WHEN OrderStatus = 'Completed' THEN 1 ELSE 0 END) AS CompletedOrders,

    SUM(CASE WHEN OrderStatus = 'Pending' THEN 1 ELSE 0 END) AS PendingOrders,

    SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) AS CancelledOrders,

    CAST(SUM(CASE WHEN OrderStatus = 'Completed' THEN 1 ELSE 0 END) * 100.0/ NULLIF(COUNT(OrderID), 0)
        AS DECIMAL(10,2)) AS CompletionRatePercentage FROM Orders;


-- =====================================================
-- QUERY 2: REGIONAL BUSINESS PERFORMANCE
-- =====================================================

-- Business Question:
-- Which region generates the highest order value,
-- and how does its order completion rate compare
-- with other regions?

-- Functions Used:
-- COUNT(), SUM(), AVG(), CASE, NULLIF(), CAST()

-- Clauses Used:
-- SELECT, FROM, GROUP BY, ORDER BY

-- Query Type:
-- Business Analysis
-- Regional Performance Analysis
-- Conditional Aggregation

SELECT Region,COUNT(OrderID) AS TotalOrders,

    SUM(OrderValue) AS TotalOrderValue,CAST(AVG(OrderValue) AS DECIMAL(12,2))
        AS AverageOrderValue,

    SUM(CASE WHEN OrderStatus = 'Completed' THEN 1 ELSE 0 END) AS CompletedOrders,

    CAST(SUM(CASE WHEN OrderStatus = 'Completed' THEN 1 ELSE 0 END) * 100.0/ NULLIF(COUNT(OrderID), 0)
        AS DECIMAL(10,2)) AS CompletionRate

FROM Orders GROUP BY Region ORDER BY TotalOrderValue DESC;


-- =====================================================
-- QUERY 3: REGIONAL ORDER STATUS ANALYSIS
-- =====================================================

-- Business Question:
-- How are completed, pending and cancelled orders
-- distributed across different regions?

-- Functions Used:
-- COUNT(), SUM(), CASE, NULLIF(), CAST()

-- Clauses Used:
-- SELECT, FROM, GROUP BY, ORDER BY

-- Query Type:
-- Business Analysis
-- Regional Order Status Analysis
-- Conditional Aggregation

SELECT Region, COUNT(OrderID) AS TotalOrders,

    SUM(CASE WHEN OrderStatus = 'Completed' THEN 1 ELSE 0 END) AS CompletedOrders,

    SUM(CASE WHEN OrderStatus = 'Pending' THEN 1 ELSE 0 END) AS PendingOrders,

    SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) AS CancelledOrders,

    CAST(SUM(CASE WHEN OrderStatus = 'Pending' THEN 1 ELSE 0 END) * 100.0/ NULLIF(COUNT(OrderID), 0)
        AS DECIMAL(10,2)) AS PendingRate,

    CAST(SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) * 100.0/ NULLIF(COUNT(OrderID), 0)
        AS DECIMAL(10,2)) AS CancellationRate

FROM Orders GROUP BY Region ORDER BY PendingRate DESC;


-- =====================================================
-- QUERY 4: MONTHLY BUSINESS PERFORMANCE
-- =====================================================

-- Business Question:
-- How does monthly order volume and order value
-- change over time?

-- Functions Used:
-- YEAR(), MONTH(), COUNT(), SUM(), AVG(), CASE()

-- Clauses Used:
-- SELECT, FROM, GROUP BY, ORDER BY

-- Query Type:
-- Business Analysis
-- Time-Based Performance Analysis
-- Trend Analysis

SELECT
    YEAR(OrderDate) AS OrderYear,

    MONTH(OrderDate) AS OrderMonth,

    COUNT(OrderID) AS TotalOrders,

    SUM(OrderValue) AS TotalOrderValue,

    CAST(AVG(OrderValue) AS DECIMAL(12,2))AS AverageOrderValue,

    SUM(CASE WHEN OrderStatus = 'Completed'
        THEN OrderValue ELSE 0 END) AS CompletedOrderValue 
        FROM Orders GROUP BY YEAR(OrderDate),MONTH(OrderDate) ORDER BY OrderYear,OrderMonth;


-- =====================================================
-- QUERY 5: TOP 10 CUSTOMERS BY ORDER VALUE
-- =====================================================

-- Business Question:
-- Which customers contribute the highest order value
-- to the business?

-- Functions Used:
-- COUNT(), SUM(), AVG()

-- Clauses Used:
-- SELECT, TOP, FROM, INNER JOIN, ON,
-- GROUP BY, ORDER BY

-- Query Type:
-- Business Analysis
-- Customer Performance Analysis
-- Customer Ranking

SELECT TOP (10) C.CustomerID,C.CustomerName,C.CustomerType,C.Region,

    COUNT(O.OrderID) AS TotalOrders,SUM(O.OrderValue) AS TotalOrderValue,

    CAST(AVG(O.OrderValue) AS DECIMAL(12,2))AS AverageOrderValue

FROM Customers AS C INNER JOIN Orders AS O ON C.CustomerID = O.CustomerID

GROUP BY
    C.CustomerID,C.CustomerName,C.CustomerType,C.Region ORDER BY TotalOrderValue DESC;


-- =====================================================
-- QUERY 6: CUSTOMER REVENUE CONTRIBUTION
-- =====================================================

-- Business Question:
-- What percentage of total order value is contributed
-- by each customer?

-- Functions Used:
-- SUM(), CAST(), NULLIF()

-- Clauses Used:
-- SELECT, FROM, GROUP BY, ORDER BY

-- Query Type:
-- Business Analysis
-- Customer Contribution Analysis
-- Revenue Concentration Analysis

WITH CustomerRevenue AS
(SELECT CustomerID,SUM(OrderValue) AS CustomerOrderValue FROM Orders
GROUP BY CustomerID)

SELECT CustomerID,CustomerOrderValue,
CAST(CustomerOrderValue * 100.0/ NULLIF(SUM(CustomerOrderValue) OVER(), 0)
        AS DECIMAL(10,2)) AS RevenueContributionPercentage

FROM CustomerRevenue ORDER BY CustomerOrderValue DESC;


-- =====================================================
-- QUERY 7: OVERALL DELIVERY PERFORMANCE
-- =====================================================

-- Business Question:
-- How efficiently are deliveries completed,
-- and how many deliveries are late or outstanding?

-- Functions Used:
-- COUNT(), AVG(), SUM(), CASE(), DATEDIFF(),
-- NULLIF(), CAST()

-- Clauses Used:
-- SELECT, FROM

-- Query Type:
-- Business Analysis
-- Delivery Performance Analysis
-- Operational KPI Analysis

SELECT COUNT(DeliveryID) AS TotalDeliveries,

SUM(CASE WHEN DeliveryDate IS NOT NULL THEN 1 ELSE 0 END) AS DeliveredOrders,

SUM(CASE WHEN DeliveryDate IS NULL THEN 1 ELSE 0 END) AS OutstandingDeliveries,

SUM(CASE WHEN DeliveryDate IS NOT NULL AND DeliveryDate > ExpectedDeliveryDate THEN 1 ELSE 0 END) AS LateDeliveries,

SUM(CASE WHEN DeliveryDate IS NOT NULL AND DeliveryDate <= ExpectedDeliveryDate THEN 1 ELSE 0 END) AS OnTimeDeliveries,

CAST(AVG(CASE WHEN DeliveryDate IS NOT NULL THEN DATEDIFF(DAY,DispatchDate,DeliveryDate)END) AS DECIMAL(10,2)) AS AverageDeliveryDays,

CAST(SUM(CASE WHEN DeliveryDate IS NOT NULL AND DeliveryDate <= ExpectedDeliveryDate THEN 1 ELSE 0 END)

* 100.0/ NULLIF(SUM(CASE WHEN DeliveryDate IS NOT NULL THEN 1 ELSE 0 END), 0 )
        AS DECIMAL(10,2)) AS OnTimeDeliveryRate FROM Deliveries;


-- =====================================================
-- QUERY 8: REGIONAL DELIVERY PERFORMANCE
-- =====================================================

-- Business Question:
-- Which regions have the highest number of late deliveries and how does delivery performance
-- differ across regions?

-- Functions Used:
-- COUNT(), SUM(), CASE(), DATEDIFF(),
-- NULLIF(), CAST()

-- Clauses Used:
-- SELECT, FROM, INNER JOIN, ON,
-- GROUP BY, ORDER BY

-- Query Type:
-- Business Analysis
-- Regional Delivery Analysis
-- Operational Performance Analysis

SELECT O.Region,COUNT(D.DeliveryID) AS TotalDeliveries,

    SUM(CASE WHEN D.DeliveryDate IS NOT NULL
        THEN 1 ELSE 0 END) AS DeliveredOrders,

    SUM(CASE WHEN D.DeliveryDate IS NOT NULL AND D.DeliveryDate > D.ExpectedDeliveryDate
        THEN 1 ELSE 0 END) AS LateDeliveries,

    SUM(CASE WHEN D.DeliveryDate IS NULL THEN 1 ELSE 0 END) AS OutstandingDeliveries,

    CAST(SUM(CASE WHEN D.DeliveryDate IS NOT NULL
             AND D.DeliveryDate > D.ExpectedDeliveryDate THEN 1 ELSE 0 END)
             * 100.0/ NULLIF(SUM(CASE WHEN D.DeliveryDate IS NOT NULL
                THEN 1 ELSE 0 END), 0 )
        AS DECIMAL(10,2)) AS LateDeliveryRate
FROM Orders AS O INNER JOIN Deliveries AS D
    ON O.OrderID = D.OrderID
GROUP BY O.Region ORDER BY LateDeliveryRate DESC;


-- =====================================================
-- QUERY 9: DELAYED DELIVERY INVESTIGATION
-- =====================================================

-- Business Question:
-- Which individual orders were delivered late, and how many days were they delayed?

-- Functions Used:
-- DATEDIFF()

-- Clauses Used:
-- SELECT, FROM, INNER JOIN, ON, WHERE,
-- ORDER BY

-- Query Type:
-- Business Analysis
-- Delivery Exception Analysis
-- Root Cause Investigation Support

SELECT O.OrderID,O.CustomerID,O.Region,O.OrderDate,
 D.DispatchDate,D.ExpectedDeliveryDate,D.DeliveryDate,

DATEDIFF(DAY,D.ExpectedDeliveryDate,D.DeliveryDate) AS DelayDays

FROM Orders AS O INNER JOIN Deliveries AS D ON O.OrderID = D.OrderID

WHERE D.DeliveryDate IS NOT NULL AND D.DeliveryDate > D.ExpectedDeliveryDate
ORDER BY DelayDays DESC;


-- =====================================================
-- QUERY 10: OPERATIONS STAFF DISTRIBUTION
-- =====================================================

-- Business Question:
-- How are operations employees distributed
-- across departments and regions?

-- Functions Used:
-- COUNT()

-- Clauses Used:
-- SELECT, FROM, GROUP BY, ORDER BY

-- Query Type:
-- Business Analysis
-- Workforce Distribution Analysis
-- Operational Resource Analysis

SELECT Department,Region,COUNT(StaffID) AS TotalStaff

FROM OperationsStaff GROUP BY Department,Region ORDER BY Department,Region;


-- =====================================================
-- QUERY 11: MONTHLY BUSINESS PERFORMANCE ANALYSIS
-- =====================================================

-- BUSINESS QUESTION:
-- How does business performance vary across months?

-- FUNCTIONS:
-- COUNT(), SUM(), AVG(), MONTH(), YEAR(),
-- DATENAME(), CASE, CAST()

-- CLAUSES:
-- SELECT, FROM, GROUP BY, ORDER BY

-- QUERY TYPE:
-- Monthly Business Performance Analysis

SELECT
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS MonthNumber,
    DATENAME(MONTH, OrderDate) AS MonthName,

    COUNT(OrderID) AS TotalOrders,

    SUM(CASE WHEN OrderStatus = 'Completed' THEN 1
        ELSE 0 END) AS CompletedOrders,

    SUM(CASE
        WHEN OrderStatus = 'Pending' THEN 1
        ELSE 0
    END) AS PendingOrders,

    SUM(CASE
        WHEN OrderStatus = 'Cancelled' THEN 1
        ELSE 0
    END) AS CancelledOrders,

    SUM(OrderValue) AS TotalOrderValue,

    SUM(CASE
        WHEN OrderStatus = 'Completed' THEN OrderValue
        ELSE 0
    END) AS CompletedOrderValue,

    CAST(AVG(OrderValue) AS DECIMAL(12,2))
        AS AverageOrderValue,

    CAST(
        SUM(CASE
            WHEN OrderStatus = 'Completed' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(OrderID)
        AS DECIMAL(5,2)
    ) AS CompletionRate

FROM Orders

GROUP BY
    YEAR(OrderDate),
    MONTH(OrderDate),
    DATENAME(MONTH, OrderDate)

ORDER BY OrderYear,MonthNumber;

USE BusinessOperationsAnalysis;
GO

-- ===========================================================
-- QUERY 12: CUSTOMER PERFORMANCE ANALYSIS
-- ===========================================================
   
-- BUSINESS QUESTION:
-- Who are the most valuable customers based on order
-- frequency, total spending, and completed order value?

-- FUNCTIONS:
-- COUNT(), SUM(), AVG(), COALESCE(), CAST(),
-- NULLIF()

-- CLAUSES:
-- SELECT, LEFT JOIN, GROUP BY, ORDER BY

-- QUERY TYPE:
-- Customer Performance Analysis

SELECT C.CustomerID, C.CustomerName,

    COUNT(O.OrderID) AS TotalOrders,

    SUM(CASE WHEN O.OrderStatus = 'Completed' THEN 1
        ELSE 0 END) AS CompletedOrders,

    SUM(CASE WHEN O.OrderStatus = 'Pending' THEN 1
        ELSE 0 END) AS PendingOrders,

    SUM(CASE WHEN O.OrderStatus = 'Cancelled' THEN 1
        ELSE 0 END) AS CancelledOrders,

    COALESCE(SUM(O.OrderValue), 0) AS TotalOrderValue,

    COALESCE(SUM(CASE WHEN O.OrderStatus = 'Completed'
            THEN O.OrderValue ELSE 0 END), 0) AS CompletedOrderValue,

    CAST(COALESCE(AVG(O.OrderValue), 0)
        AS DECIMAL(12,2)) AS AverageOrderValue,

    CAST(SUM(CASE WHEN O.OrderStatus = 'Completed' THEN 1
            ELSE 0 END) * 100.0 /NULLIF(COUNT(O.OrderID), 0)
        AS DECIMAL(5,2) ) AS CompletionRate

FROM Customers C LEFT JOIN Orders O
    ON C.CustomerID = O.CustomerID GROUP BY
    C.CustomerID,
    C.CustomerName
ORDER BY TotalOrderValue DESC;



-- ==========================================================
-- QUERY 13: CUSTOMER REVENUE CONCENTRATION ANALYSIS
-- ==========================================================

-- BUSINESS QUESTION:
-- How much of the total business order value is
-- contributed by the top 10 customers?

-- FUNCTIONS:
-- SUM(), TOP, CAST(), ROUND()

-- CLAUSES:
-- SELECT, FROM, GROUP BY, ORDER BY

-- QUERY TYPE:
-- Customer Revenue Concentration Analysis

WITH CustomerRevenue AS
(SELECT C.CustomerID,
        C.CustomerName,
        SUM(O.OrderValue) AS TotalOrderValue

    FROM Customers C

    INNER JOIN Orders O
        ON C.CustomerID = O.CustomerID

    GROUP BY
        C.CustomerID,
        C.CustomerName
),

RankedCustomers AS
(
    SELECT
        CustomerID,
        CustomerName,
        TotalOrderValue,

        ROW_NUMBER() OVER (
            ORDER BY TotalOrderValue DESC
        ) AS CustomerRank

    FROM CustomerRevenue
)

SELECT
    SUM(CASE
        WHEN CustomerRank <= 10
        THEN TotalOrderValue
        ELSE 0
    END) AS Top10CustomerRevenue,

    SUM(TotalOrderValue) AS TotalCustomerRevenue,

    CAST(
        SUM(CASE
            WHEN CustomerRank <= 10
            THEN TotalOrderValue
            ELSE 0
        END) * 100.0 /
        NULLIF(SUM(TotalOrderValue), 0)
        AS DECIMAL(5,2)
    ) AS Top10RevenueContributionPercentage

FROM RankedCustomers;

USE BusinessOperationsAnalysis;
GO





