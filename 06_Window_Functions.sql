-- =====================================================
-- PROJECT: SQL – BUSINESS OPERATIONS PERFORMANCE ANALYSIS
-- SECTION: WINDOW FUNCTIONS
-- DATABASE: BusinessOperationsAnalysis
-- PURPOSE: Analysing business performance using
--          SQL Window Functions.
-- =====================================================

USE BusinessOperationsAnalysis;
GO

-- Query 1: Ranking Orders by Order Value
--
-- Business Question:
-- Which orders have the highest and lowest order values,
-- and what is the ranking of each order?
--
-- Functions Used:
-- ROW_NUMBER()
--
-- Clauses Used:
-- SELECT, FROM, ORDER BY, OVER
--
-- Query Type:
-- Window Function
-- Ranking Function

SELECT OrderID,OrderDate,Region,OrderValue,
    ROW_NUMBER() OVER(ORDER BY OrderValue DESC) AS OrderRank
FROM Orders
ORDER BY OrderValue DESC;

-- Query 2: Ranking Orders Within Each Region
--
-- Business Question:
-- Which orders have the highest value within each region?
--
-- Functions Used:
-- ROW_NUMBER()
--
-- Clauses Used:
-- SELECT, FROM, PARTITION BY, ORDER BY, OVER
--
-- Query Type:
-- Window Function
-- Ranking with PARTITION BY

SELECT OrderID,OrderDate,Region,OrderValue,
    ROW_NUMBER() OVER(PARTITION BY Region
        ORDER BY OrderValue DESC) AS RegionalOrderRank
FROM Orders
ORDER BY Region, RegionalOrderRank;


-- Query 3: Ranking Orders Using RANK()
--
-- Business Question:
-- How do orders rank by value, allowing ties to share the same rank?
--
-- Functions Used:
-- RANK()
--
-- Clauses Used:
-- SELECT, FROM, OVER, ORDER BY
--
-- Query Type:
-- Window Function
-- Ranking Function

SELECT
    OrderID,
    Region,
    OrderValue,
    RANK() OVER
    (ORDER BY OrderValue DESC) AS OrderRank
FROM Orders
ORDER BY OrderValue DESC;


-- Query 4: Ranking Orders Using DENSE_RANK()
--
-- Business Question:
-- How do orders rank by value without skipping ranking numbers?
--
-- Functions Used:
-- DENSE_RANK()
--
-- Clauses Used:
-- SELECT, FROM, OVER, ORDER BY
--
-- Query Type:
-- Window Function
-- Ranking Function

SELECT
    OrderID,
    Region,
    OrderValue,
    DENSE_RANK() OVER
    (ORDER BY OrderValue DESC) AS DenseOrderRank
FROM Orders
ORDER BY OrderValue DESC;



-- Query 5: Regional Order Ranking
--
-- Business Question:
-- What is the ranking of each order within its region?
--
-- Functions Used:
-- RANK()
--
-- Clauses Used:
-- SELECT, FROM, PARTITION BY, OVER, ORDER BY
--
-- Query Type:
-- Window Function
-- Ranking with PARTITION BY

SELECT
    OrderID,
    Region,
    OrderValue,
    RANK() OVER
    (PARTITION BY Region
        ORDER BY OrderValue DESC) AS RegionalRank
FROM Orders
ORDER BY Region, RegionalRank;



-- Query 6: Running Total of Order Values
--
-- Business Question:
-- How does cumulative order value increase across orders?
--
-- Functions Used:
-- SUM()
--
-- Clauses Used:
-- SELECT, FROM, OVER, ORDER BY,
-- ROWS BETWEEN, UNBOUNDED PRECEDING, AND CURRENT ROW
--
-- Query Type:
-- Window Function
-- Running Total

SELECT
    OrderID,
    OrderDate,
    OrderValue,
    SUM(OrderValue) OVER(ORDER BY OrderDate, OrderID
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW) AS RunningTotal
FROM Orders
ORDER BY OrderDate, OrderID;


-- Query 7: Running Total by Region
--
-- Business Question:
-- How does cumulative order value grow within each region?
--
-- Functions Used:
-- SUM()
--
-- Clauses Used:
-- SELECT, FROM, PARTITION BY, OVER,
-- ORDER BY, ROWS BETWEEN, UNBOUNDED PRECEDING,
-- AND CURRENT ROW
--
-- Query Type:
-- Window Function
-- Partitioned Running Total

SELECT
    OrderID,
    OrderDate,
    Region,
    OrderValue,
    SUM(OrderValue) OVER(PARTITION BY Region
        ORDER BY OrderDate, OrderID
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW) AS RegionalRunningTotal
FROM Orders ORDER BY Region, OrderDate, OrderID;

-- Query 8: Regional Average Order Value
--
-- Business Question:
-- How does each order compare with its regional average?
--
-- Functions Used:
-- AVG()
--
-- Clauses Used:
-- SELECT, FROM, PARTITION BY, OVER, ORDER BY
--
-- Query Type:
-- Window Function
-- Partitioned Aggregate

SELECT
    OrderID,
    Region,
    OrderValue,
    AVG(OrderValue) OVER
    (PARTITION BY Region) AS RegionalAverage
FROM Orders ORDER BY Region, OrderValue DESC;




-- Query 9: Comparing Orders with Regional Averages
--
-- Business Question:
-- Which orders are above or below their regional average?
--
-- Functions Used:
-- AVG(), CASE
--
-- Clauses Used:
-- WITH, SELECT, FROM, PARTITION BY, OVER, ORDER BY
--
-- Query Type:
-- Window Function
-- CTE with Conditional Classification

WITH RegionalOrderComparison AS
(SELECT OrderID,
        Region,
        OrderValue,
        AVG(OrderValue) OVER
        (PARTITION BY Region) AS RegionalAverage FROM Orders)

SELECT OrderID,
    Region,
    OrderValue,
    RegionalAverage,
    CASE WHEN OrderValue > RegionalAverage THEN 'Above Average'
        WHEN OrderValue < RegionalAverage THEN 'Below Average'
        ELSE 'Equal to Average'
    END AS Performance
FROM RegionalOrderComparison
ORDER BY Region, OrderValue DESC;



-- Query 10: Comparing Orders Using LAG()
--
-- Business Question:
-- How does each order value compare with the previous order?
--
-- Functions Used:
-- LAG()
--
-- Clauses Used:
-- SELECT, FROM, OVER, ORDER BY
--
-- Query Type:
-- Window Function
-- Offset Function

SELECT
    OrderID,
    OrderDate,
    OrderValue,
    LAG(OrderValue) OVER(ORDER BY OrderDate, OrderID ) AS PreviousOrderValue
FROM Orders
ORDER BY OrderDate, OrderID;



-- Query 11: Comparing Orders Using LEAD()
--
-- Business Question:
-- What is the value of the next order?
--
-- Functions Used:
-- LEAD()
--
-- Clauses Used:
-- SELECT, FROM, OVER, ORDER BY
--
-- Query Type:
-- Window Function
-- Offset Function

SELECT
    OrderID,
    OrderDate,
    OrderValue,
    LEAD(OrderValue) OVER
    (ORDER BY OrderDate, OrderID) AS NextOrderValue
FROM Orders
ORDER BY OrderDate, OrderID;


-- Query 12: Month-on-Month Revenue Comparison
--
-- Business Question:
-- How does monthly revenue compare with the previous month?
--
-- Functions Used:
-- SUM(), YEAR(), MONTH(), LAG()
--
-- Clauses Used:
-- WITH, SELECT, FROM, GROUP BY, OVER, ORDER BY
--
-- Query Type:
-- Window Function
-- Multiple CTEs and LAG()

WITH MonthlyRevenue AS
(SELECT YEAR(OrderDate) AS OrderYear,
        MONTH(OrderDate) AS OrderMonth,
        SUM(OrderValue) AS TotalRevenue
    FROM Orders
    GROUP BY YEAR(OrderDate),MONTH(OrderDate))

SELECT
    OrderYear,
    OrderMonth,
    TotalRevenue,
    LAG(TotalRevenue) OVER
    (ORDER BY OrderYear, OrderMonth) AS PreviousMonthRevenue
FROM MonthlyRevenue
ORDER BY OrderYear, OrderMonth;


-- Query 13: Month-on-Month Revenue Growth
--
-- Business Question:
-- What is the percentage change in revenue compared
-- with the previous month?
--
-- Functions Used:
-- SUM(), YEAR(), MONTH(), LAG(), CASE
--
-- Clauses Used:
-- WITH, SELECT, FROM, GROUP BY, OVER, ORDER BY
--
-- Query Type:
-- Window Function
-- Multiple CTEs and Percentage Calculation

WITH MonthlyRevenue AS
(SELECT YEAR(OrderDate) AS OrderYear,
        MONTH(OrderDate) AS OrderMonth,
        SUM(OrderValue) AS TotalRevenue
    FROM Orders GROUP BY YEAR(OrderDate),MONTH(OrderDate)),
RevenueComparison AS
(SELECT OrderYear,
        OrderMonth,
        TotalRevenue,
        LAG(TotalRevenue) OVER
        (ORDER BY OrderYear, OrderMonth) AS PreviousMonthRevenue
    FROM MonthlyRevenue)

SELECT
    OrderYear,
    OrderMonth,
    TotalRevenue,
    PreviousMonthRevenue,
    CASE
        WHEN PreviousMonthRevenue IS NULL
          OR PreviousMonthRevenue = 0
            THEN NULL ELSE CAST((TotalRevenue - PreviousMonthRevenue)
                * 100.0 / PreviousMonthRevenue
                AS DECIMAL(10,2))
    END AS RevenueGrowthPercentage
FROM RevenueComparison
ORDER BY OrderYear, OrderMonth;


-- Query 14: Top Three Orders in Each Region
--
-- Business Question:
-- Which are the three highest-value orders in each region?
--
-- Functions Used:
-- ROW_NUMBER()
--
-- Clauses Used:
-- WITH, SELECT, FROM, PARTITION BY, OVER, ORDER BY, WHERE
--
-- Query Type:
-- Window Function
-- CTE with Ranking and Filtering

WITH RegionalOrderRanking AS
(SELECT
        OrderID,
        Region,
        OrderValue,
        ROW_NUMBER() OVER(PARTITION BY Region
            ORDER BY OrderValue DESC) AS RegionalRank
    FROM Orders)

SELECT
    OrderID,
    Region,
    OrderValue,
    RegionalRank
FROM RegionalOrderRanking
WHERE RegionalRank <= 3
ORDER BY Region, RegionalRank;


-- Query 15: Customer Order Ranking
--
-- Business Question:
-- Which customers generate the highest total order value?
--
-- Functions Used:
-- SUM(), DENSE_RANK()
--
-- Clauses Used:
-- WITH, SELECT, FROM, INNER JOIN, ON,
-- GROUP BY, OVER, ORDER BY
--
-- Query Type:
-- Window Function
-- Aggregation with Ranking

WITH CustomerRevenue AS
(SELECT
        C.CustomerID,
        C.CustomerName,
        SUM(O.OrderValue) AS TotalRevenue
    FROM Customers AS C
    INNER JOIN Orders AS O
        ON C.CustomerID = O.CustomerID
    GROUP BY
        C.CustomerID,
        C.CustomerName)

SELECT
    CustomerID,
    CustomerName,
    TotalRevenue,
    DENSE_RANK() OVER
    (ORDER BY TotalRevenue DESC) AS CustomerRank FROM CustomerRevenue ORDER BY CustomerRank;


-- Query 16: Delivery Duration Ranking
--
-- Business Question:
-- Which deliveries took the longest time to complete?
--
-- Functions Used:
-- DATEDIFF(), RANK()
--
-- Clauses Used:
-- SELECT, FROM, OVER, ORDER BY
--
-- Query Type:
-- Window Function
-- Ranking with Calculated Values

SELECT
    DeliveryID,
    OrderID,
    DispatchDate,
    DeliveryDate,
    DATEDIFF(DAY, DispatchDate, DeliveryDate)
        AS DeliveryDays,
    RANK() OVER
    (ORDER BY DATEDIFF(DAY, DispatchDate, DeliveryDate) DESC) AS DurationRank
FROM Deliveries WHERE DeliveryDate IS NOT NULL ORDER BY DurationRank;

-- Query 17: Regional Contribution to Total Revenue
--
-- Business Question:
-- What percentage of total company revenue comes from each region?
--
-- Functions Used:
-- SUM()
--
-- Clauses Used:
-- SELECT, FROM, PARTITION BY, OVER, GROUP BY, ORDER BY
--
-- Query Type:
-- Window Function
-- Percentage of Total

WITH RegionalRevenue AS
(SELECT Region,SUM(OrderValue) AS TotalRevenue
    FROM Orders
    GROUP BY Region)

SELECT
    Region,
    TotalRevenue,
    SUM(TotalRevenue) OVER () AS CompanyRevenue,
    CAST(TotalRevenue * 100.0 /
        SUM(TotalRevenue) OVER ()
        AS DECIMAL(10,2)) AS RevenueContributionPercentage
FROM RegionalRevenue
ORDER BY TotalRevenue DESC;