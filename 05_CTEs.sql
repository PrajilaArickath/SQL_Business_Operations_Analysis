-- =====================================================
-- PROJECT: SQL – BUSINESS OPERATIONS PERFORMANCE ANALYSIS
-- SECTION: COMMON TABLE EXPRESSIONS (CTEs)
-- DATABASE: BusinessOperationsAnalysis
-- PURPOSE: Simplifying complex SQL queries using
--          Common Table Expressions.
-- =====================================================

USE BusinessOperationsAnalysis;
go

-- Query 1: Orders Above Average Order Value Using CTE
--
-- Business Question:
-- Which orders have an order value greater than the company's average order value?
--
-- Functions Used:
-- AVG()
--
-- Clauses Used:
-- WITH, SELECT, FROM, WHERE, ORDER BY
--
-- Query Type:
-- Common Table Expression (CTE)
-- Single CTE

WITH AverageOrderValue AS
(SELECT AVG(OrderValue) AS AverageValue FROM Orders)

SELECT
    O.OrderID,
    O.OrderDate,
    O.OrderValue,
    O.OrderStatus
FROM Orders AS O
CROSS JOIN AverageOrderValue AS A
WHERE O.OrderValue > A.AverageValue
ORDER BY O.OrderValue DESC;


-- Query 2: Regional Order Performance Using CTE
--
-- Business Question:
-- How many orders were received in each region,
-- and what was the total order value for each region?
--
-- Functions Used:
-- COUNT(), SUM()
--
-- Clauses Used:
-- WITH, SELECT, FROM, GROUP BY, ORDER BY
--
-- Query Type:
-- Common Table Expression (CTE)
-- Single CTE

WITH RegionalPerformance AS
(SELECT Region,COUNT(OrderID) AS TotalOrders,SUM(OrderValue) AS TotalOrderValue
    FROM Orders GROUP BY Region)

SELECT
    Region,
    TotalOrders,
    TotalOrderValue
FROM RegionalPerformance
ORDER BY TotalOrderValue DESC;


-- Query 3: Order Status Performance by Region Using CTE
--
-- Business Question:
-- How many completed, pending and cancelled orders are there in each region?
--
-- Functions Used:
-- COUNT()
--
-- Clauses Used:
-- WITH, SELECT, FROM, GROUP BY, ORDER BY
--
-- Query Type:
-- Common Table Expression (CTE)
-- Single CTE

WITH RegionalOrderStatus AS
(SELECT Region,OrderStatus,
        COUNT(OrderID) AS TotalOrders
    FROM Orders
    GROUP BY Region, OrderStatus)

SELECT
    Region,
    OrderStatus,
    TotalOrders
FROM RegionalOrderStatus ORDER BY Region, OrderStatus;


-- Query 4: Customer Order Summary Using CTE
--
-- Business Question:
-- How many orders has each customer placed, and what is the total value of their orders?
--
-- Functions Used:
-- COUNT(), SUM()
--
-- Clauses Used:
-- WITH, SELECT, FROM, GROUP BY, ORDER BY
--
-- Query Type:
-- Common Table Expression (CTE)
-- Single CTE


WITH CustomerOrderSummary AS (SELECT
        C.CustomerID,
        C.CustomerName,
        COUNT(O.OrderID) AS TotalOrders,
        SUM(O.OrderValue) AS TotalOrderValue
    FROM Customers AS C
    INNER JOIN Orders AS O
        ON C.CustomerID = O.CustomerID
    GROUP BY
        C.CustomerID,
        C.CustomerName)

SELECT
    CustomerID,
    CustomerName,
    TotalOrders,
    TotalOrderValue
FROM CustomerOrderSummary
ORDER BY TotalOrderValue DESC;

-- Query 5: Customers with Above-Average Order Value
--
-- Business Question:
-- Which customers have a total order value
-- greater than the average total order value
-- across all customers?
--
-- Functions Used:
-- SUM(), AVG()
--
-- Clauses Used:
-- WITH, SELECT, FROM, GROUP BY, CROSS JOIN,
-- WHERE, ORDER BY
--
-- Query Type:
-- Common Table Expression (CTE)
-- Multiple CTEs

WITH CustomerTotals AS
(SELECT C.CustomerID,
        C.CustomerName,
        SUM(O.OrderValue) AS TotalOrderValue
    FROM Customers AS C
    INNER JOIN Orders AS O
        ON C.CustomerID = O.CustomerID
    GROUP BY
        C.CustomerID,
        C.CustomerName),
AverageCustomerValue AS (SELECT AVG(TotalOrderValue) AS AverageValue
    FROM CustomerTotals)

SELECT
    CT.CustomerID,
    CT.CustomerName,
    CT.TotalOrderValue
FROM CustomerTotals AS CT
CROSS JOIN AverageCustomerValue AS AC WHERE CT.TotalOrderValue > AC.AverageValue
ORDER BY CT.TotalOrderValue DESC;


-- Query 6: Regional Delivery Performance Using CTE
--
-- Business Question:
-- How many deliveries were handled in each region,and what was the average delivery cost?
--
-- Functions Used:
-- COUNT(), AVG()
--
-- Clauses Used:
-- WITH, SELECT, FROM, GROUP BY, ORDER BY
--
-- Query Type:
-- Common Table Expression (CTE)
-- Single CTE

WITH RegionalDeliveryPerformance AS
(SELECT O.Region,COUNT(D.DeliveryID) AS TotalDeliveries,
        AVG(D.DeliveryCost) AS AverageDeliveryCost
    FROM Deliveries AS D
    INNER JOIN Orders AS O
        ON D.OrderID = O.OrderID
    GROUP BY O.Region)

SELECT Region,
    TotalDeliveries,
    AverageDeliveryCost
FROM RegionalDeliveryPerformance ORDER BY AverageDeliveryCost DESC;


-- Query 8: Late Delivery Analysis Using CTE
--
-- Business Question:
-- Which deliveries arrived later than their expected delivery dates, and how many days late were they?
--
-- Functions Used:
-- DATEDIFF()
--
-- Clauses Used:
-- WITH, SELECT, FROM, WHERE, ORDER BY
--
-- Query Type:
-- Common Table Expression (CTE)
-- Single CTE

WITH LateDeliveries AS (SELECT DeliveryID,
        OrderID,
        ExpectedDeliveryDate,
        DeliveryDate,
        DATEDIFF(DAY, ExpectedDeliveryDate, DeliveryDate)
            AS DaysLate
    FROM Deliveries
    WHERE DeliveryDate > ExpectedDeliveryDate)

SELECT
    DeliveryID,
    OrderID,
    ExpectedDeliveryDate,
    DeliveryDate,
    DaysLate
FROM LateDeliveries
ORDER BY DaysLate DESC;


USE BusinessOperationsAnalysis;
go

-- Query 9: Delivery Performance Summary Using CTE
--
-- Business Question:
-- What is the total number of deliveries,-- Query 10: Customer Order and Delivery Summary Using CTE
--
-- Business Question:
-- How many orders and deliveries does each customer have,
-- and what is their total order value?
--
-- Functions Used:
-- COUNT(), SUM()
--
-- Clauses Used:
-- WITH, SELECT, FROM, INNER JOIN, ON,
-- GROUP BY, ORDER BY
--
-- Query Type:
-- Common Table Expression (CTE)
-- Single CTE with multiple INNER JOINs

WITH CustomerOperationsSummary AS
(
    SELECT
        C.CustomerID,
        C.CustomerName,
        COUNT(DISTINCT O.OrderID) AS TotalOrders,
        COUNT(DISTINCT D.DeliveryID) AS TotalDeliveries,
        SUM(O.OrderValue) AS TotalOrderValue
    FROM Customers AS C
    INNER JOIN Orders AS O
        ON C.CustomerID = O.CustomerID
    INNER JOIN Deliveries AS D
        ON O.OrderID = D.OrderID
    GROUP BY
        C.CustomerID,
        C.CustomerName
)

SELECT
    CustomerID,
    CustomerName,
    TotalOrders,
    TotalDeliveries,
    TotalOrderValue
FROM CustomerOperationsSummary
ORDER BY TotalOrderValue DESC; average delivery cost and average delivery time?
--
-- Functions Used:
-- COUNT(), AVG(), DATEDIFF()
--
-- Clauses Used:
-- WITH, SELECT, FROM
--
-- Query Type:
-- Common Table Expression (CTE)
-- Single CTE


WITH DeliverySummary AS
(SELECT COUNT(DeliveryID) AS TotalDeliveries,
        AVG(DeliveryCost) AS AverageDeliveryCost,
        CAST(AVG(DATEDIFF(DAY, DispatchDate, DeliveryDate))
            AS DECIMAL(10,2)) AS AverageDeliveryDays FROM Deliveries)
SELECT
    TotalDeliveries,
    AverageDeliveryCost,
    AverageDeliveryDays
FROM DeliverySummary;

USE BusinessOperationsAnalysis;
GO

-- Query 11: Delivery Performance Classification Using CTE
--
-- Business Question:
-- How many deliveries were early, on time or late?
--
-- Functions Used:
-- COUNT(), CASE
--
-- Clauses Used:
-- WITH, SELECT, FROM, GROUP BY, ORDER BY
--
-- Query Type:
-- Common Table Expression (CTE)
-- Single CTE with CASE expression

WITH DeliveryClassification AS
(SELECT DeliveryID,CASE
            WHEN DeliveryDate < ExpectedDeliveryDate
                THEN 'Early'
            WHEN DeliveryDate = ExpectedDeliveryDate
                THEN 'On Time'
            WHEN DeliveryDate > ExpectedDeliveryDate
                THEN 'Late'
            ELSE 'Not Delivered'
        END AS DeliveryPerformance
    FROM Deliveries)

SELECT
    DeliveryPerformance,
    COUNT(DeliveryID) AS TotalDeliveries
FROM DeliveryClassification
GROUP BY DeliveryPerformance
ORDER BY TotalDeliveries DESC;



-- Query 12: Regional Order and Delivery Performance
-- Using Multiple CTEs
--
-- Business Question:
-- How do order values and delivery costs compare across regions?
--
-- Functions Used:
-- COUNT(), SUM(), AVG()
--
-- Clauses Used:
-- WITH, SELECT, FROM, GROUP BY,
-- INNER JOIN, ON, ORDER BY
--
-- Query Type:
-- Common Table Expression (CTE)
-- Multiple CTEs

WITH RegionalOrderSummary AS(SELECT Region,
        COUNT(OrderID) AS TotalOrders,
        SUM(OrderValue) AS TotalOrderValue
    FROM Orders
    GROUP BY Region),
RegionalDeliverySummary AS
(SELECT O.Region,COUNT(D.DeliveryID) AS TotalDeliveries,
        AVG(D.DeliveryCost) AS AverageDeliveryCost
    FROM Orders AS O INNER JOIN Deliveries AS D
        ON O.OrderID = D.OrderID
    GROUP BY O.Region)

SELECT
    ROS.Region,
    ROS.TotalOrders,
    ROS.TotalOrderValue,
    RDS.TotalDeliveries,
    RDS.AverageDeliveryCost
FROM RegionalOrderSummary AS ROS
INNER JOIN RegionalDeliverySummary AS RDS
    ON ROS.Region = RDS.Region
ORDER BY ROS.TotalOrderValue DESC;



-- Query 13: Customers with Multiple Orders Using CTE
--
-- Business Question:
-- Which customers have placed more than five orders?
--
-- Functions Used:
-- COUNT()
--
-- Clauses Used:
-- WITH, SELECT, FROM, INNER JOIN, ON,
-- GROUP BY, HAVING, ORDER BY
--
-- Query Type:
-- Common Table Expression (CTE)
-- Single CTE with HAVING

WITH CustomerOrderCounts AS(SELECT C.CustomerID, C.CustomerName,
  COUNT(O.OrderID) AS TotalOrders
    FROM Customers AS C INNER JOIN Orders AS O
        ON C.CustomerID = O.CustomerID
    GROUP BY
        C.CustomerID,
        C.CustomerName
    HAVING COUNT(O.OrderID) > 5)

SELECT
    CustomerID,
    CustomerName,
    TotalOrders
FROM CustomerOrderCounts
ORDER BY TotalOrders DESC;


-- Query 14: Staff Distribution by Department and Region
-- Using CTE
--
-- Business Question:
-- How many operations staff members work in each department and region?
--
-- Functions Used:
-- COUNT()
--
-- Clauses Used:
-- WITH, SELECT, FROM, GROUP BY, ORDER BY
--
-- Query Type:
-- Common Table Expression (CTE)
-- Single CTE

WITH StaffDistribution AS
(SELECT Department,
        Region,COUNT(StaffID) AS TotalStaff
    FROM OperationsStaff
    GROUP BY Department,Region)

SELECT
    Department,
    Region,
    TotalStaff
FROM StaffDistribution ORDER BY Department, Region;


-- Query 15: Comprehensive Business Performance Summary
-- Using Multiple CTEs
--
-- Business Question:
-- What are the overall order, customer and delivery performance indicators?
--
-- Functions Used:
-- COUNT(), SUM(), AVG()
--
-- Clauses Used:
-- WITH, SELECT, FROM
--
-- Query Type:
-- Common Table Expression (CTE)
-- Multiple CTEs

WITH OrderMetrics AS(SELECT
        COUNT(OrderID) AS TotalOrders,
        SUM(OrderValue) AS TotalRevenue,
        AVG(OrderValue) AS AverageOrderValue
    FROM Orders),CustomerMetrics AS
(SELECT COUNT(DISTINCT CustomerID) AS ActiveCustomers
    FROM Orders),
DeliveryMetrics AS(SELECT
        COUNT(DeliveryID) AS TotalDeliveries,
        AVG(DeliveryCost) AS AverageDeliveryCost FROM Deliveries)


SELECT
    O.TotalOrders,
    O.TotalRevenue,
    O.AverageOrderValue,
    C.ActiveCustomers,
    D.TotalDeliveries,
    D.AverageDeliveryCost
FROM OrderMetrics AS O
CROSS JOIN CustomerMetrics AS C CROSS JOIN DeliveryMetrics AS D;


