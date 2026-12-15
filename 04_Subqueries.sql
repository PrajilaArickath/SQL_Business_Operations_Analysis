-- =====================================================
-- PROJECT: SQL – BUSINESS OPERATIONS PERFORMANCE ANALYSIS
-- SECTION: SQL SUBQUERIES
-- DATABASE: BusinessOperationsAnalysis
-- PURPOSE: Analysing business data using queries
--          nested inside other SQL queries.
-- =====================================================

USE BusinessOperationsAnalysis;
GO


-- Query 1: Orders Above Average Order Value

-- Business Question-1
-- Which orders have an order value greater than the company's average order value?

-- Functions Used:
-- AVG()
-- Clauses Used:
-- WHERE
-- SQL Concept:
-- Single-Row Subquery


SELECT
    OrderID,
    OrderValue
FROM Orders
WHERE OrderValue >(SELECT AVG(OrderValue)FROM Orders);

-- Query 2: Customers with Above-Average Order Value
-- Business Question:
-- Which customers have placed orders with a value greater than the company's average order value?
-- Functions Used:
-- AVG()
-- Clauses Used:
-- INNER JOIN, ON, WHERE,ORDER BY

SELECT
    C.CustomerID,
    C.CustomerName,
    O.OrderID,
    O.OrderValue
FROM Customers AS C
INNER JOIN Orders AS O
    ON C.CustomerID = O.CustomerID WHERE O.OrderValue >
(SELECT AVG(OrderValue) FROM Orders)ORDER BY O.OrderValue DESC;


-- Query 3: Customers with Total Order Value Above Company Average
-- Business Question-3
-- Which customers have a combined order value greater than the company's average individual order value?

-- Functions Used:
-- SUM(), AVG()
-- Clauses Used:
-- INNER JOIN, ON, GROUP BY, HAVING, ORDER BY
-- Query Type:
-- Multiple-Row Subquery
-- Aggregate Subquery

SELECT C.CustomerID,
    C.CustomerName,SUM(O.OrderValue) AS TotalOrderValue
FROM Customers AS C INNER JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID,C.CustomerName

HAVING SUM(O.OrderValue) >(SELECT AVG(OrderValue)FROM Orders)
ORDER BY TotalOrderValue DESC;


-- Query 4: Customers Who Have Placed Orders

-- Business Question-4
-- Which customers have placed at least one order with the company?

-- Functions Used:
-- None
--
-- Clauses Used:
-- WHERE, ORDER BY
--
-- Query Type:
-- Correlated Subquery
-- EXISTS Subquery

SELECT
    C.CustomerID,
    C.CustomerName,
    C.Region
FROM Customers AS C
WHERE EXISTS
(
    SELECT 1
    FROM Orders AS O
    WHERE O.CustomerID = C.CustomerID
)
ORDER BY C.CustomerName ASC;



-- Query 5: Customers with Their Total Number of Orders
-- Business Question-5
-- Which customers have placed orders with the company,and how many orders has each customer placed?

-- Functions Used:
-- COUNT()
--
-- Clauses Used:
-- WHERE, GROUP BY, ORDER BY
--
-- Query Type:
-- Correlated Subquery
-- EXISTS Subquery
-- Scalar Subquery

SELECT
    C.CustomerID,
    C.CustomerName,
    C.Region,
    (SELECT COUNT(*)FROM Orders AS O
        WHERE O.CustomerID = C.CustomerID) AS TotalOrders FROM Customers AS C
WHERE EXISTS
(SELECT 1
    FROM Orders AS O
    WHERE O.CustomerID = C.CustomerID)
ORDER BY TotalOrders DESC;

-- Query 6: Customers Who Have Never Placed Orders
-- Business Question-6
-- Which registered customers have never placed an order with the company?

-- Functions Used:
-- None
-- Clauses Used:
-- WHERE, ORDER BY
-- Query Type:
-- Correlated Subquery
-- NOT EXISTS Subquery

SELECT
    C.CustomerID,
    C.CustomerName,
    C.Region
FROM Customers AS C
WHERE NOT EXISTS
(SELECT 1
    FROM Orders AS O
    WHERE O.CustomerID = C.CustomerID)
ORDER BY C.CustomerName ASC;

use BusinessOperationsAnalysis; 
go

-- Query 7: Orders Above Regional Average Order Value
--
-- Business Question:
-- Which orders have an order value greater than
-- the average order value of their respective region?
--
-- Functions Used:
-- AVG()
--
-- Clauses Used:
-- WHERE, ORDER BY
--
-- Query Type:
-- Correlated Subquery
-- Aggregate Subquery

SELECT
    CurrentOrder.OrderID,
    CurrentOrder.Region,
    CurrentOrder.OrderValue
FROM Orders AS CurrentOrder
WHERE CurrentOrder.OrderValue >
(SELECT AVG(RegionalOrders.OrderValue)
    FROM Orders AS RegionalOrders
    WHERE RegionalOrders.Region = CurrentOrder.Region)
ORDER BY CurrentOrder.Region, CurrentOrder.OrderValue DESC;

-- Query 8: Customers Who Have Placed Cancelled Orders
--
-- Business Question:
-- Which customers have placed at least one cancelled
-- order with the company?
--
-- Functions Used:
-- None
--
-- Clauses Used:
-- WHERE, ORDER BY
--
-- Query Type:
-- Multiple-Row Subquery
-- IN Subquery

SELECT
    CustomerID,
    CustomerName,
    Region
FROM Customers
WHERE CustomerID IN
(SELECT CustomerID
    FROM Orders
    WHERE OrderStatus = 'Cancelled')
ORDER BY CustomerName ASC;


-- Query 9: Customers Who Have Never Placed Cancelled Orders
--
-- Business Question:
-- Which customers have not placed any cancelled orders
-- with the company?
--
-- Functions Used:
-- None
--
-- Clauses Used:
-- WHERE, ORDER BY
--
-- Query Type:
-- Multiple-Row Subquery
-- NOT IN Subquery

SELECT
    CustomerID,
    CustomerName,
    Region
FROM Customers
WHERE CustomerID NOT IN
(SELECT CustomerID
    FROM Orders
    WHERE OrderStatus = 'Cancelled')
ORDER BY CustomerName ASC;


-- Query 10: Orders Above Average Completed Order Value
--
-- Business Question:
-- Which orders have an order value greater than
-- the average order value of completed orders?
--
-- Functions Used:
-- AVG()
--
-- Clauses Used:
-- WHERE, ORDER BY
--
-- Query Type:
-- Single-Row Subquery
-- Aggregate Subquery

SELECT
    OrderID,OrderDate,OrderValue,OrderStatus
FROM Orders
WHERE OrderValue >
(SELECT AVG(OrderValue)
    FROM Orders
    WHERE OrderStatus = 'Completed')
ORDER BY OrderValue DESC;


-- Query 11: Orders Above the Highest Order Value in South Region
--
-- Business Question:
-- Which orders have an order value greater than
-- the highest order value recorded in the South region?
--
-- Functions Used:
-- MAX()
--
-- Clauses Used:
-- WHERE, ORDER BY
--
-- Query Type:
-- Single-Row Subquery
-- Scalar Subquery
-- Aggregate Subquery

SELECT OrderID,
    Region,
    OrderValue,
    OrderStatus
FROM Orders
WHERE OrderValue >
(SELECT MAX(OrderValue)FROM Orders
    WHERE Region = 'South')ORDER BY OrderValue DESC;

    -- Query 12: Orders Above at Least One Regional Average
--
-- Business Question:
-- Which orders have an order value greater than the
-- average order value of at least one region?
--
-- Functions Used:
-- AVG()
--
-- Clauses Used:
-- WHERE, GROUP BY, ORDER BY
--
-- Query Type:
-- Multiple-Row Subquery
-- ANY Operator
-- Aggregate Subquery

SELECT OrderID,Region,OrderValue,OrderStatus
FROM Orders
WHERE OrderValue > ANY
(SELECT AVG(OrderValue)
    FROM Orders
    GROUP BY Region)
ORDER BY OrderValue DESC;

-- Query 13: Orders Above All Regional Averages
--
-- Business Question:
-- Which orders have an order value greater than the
-- average order value of every region?
--
-- Functions Used:
-- AVG()
--
-- Clauses Used:
-- WHERE, GROUP BY, ORDER BY
--
-- Query Type:
-- Multiple-Row Subquery
-- ALL Operator
-- Aggregate Subquery

SELECT
    OrderID,
    Region,
    OrderValue,
    OrderStatus
FROM Orders
WHERE OrderValue > ALL
(SELECT AVG(OrderValue)
    FROM Orders
    GROUP BY Region)
ORDER BY OrderValue DESC;

-- Query 14: Customers with Above-Average Total Order Value
--
-- Business Question:
-- Which customers have a total order value greater than
-- the average total order value per customer?
--
-- Functions Used:
-- SUM(), AVG()
--
-- Clauses Used:
-- GROUP BY, HAVING, ORDER BY
--
-- Query Type:
-- Nested Subquery
-- Multiple-Row Subquery
-- Aggregate Subquery

SELECT
    CustomerID,
    SUM(OrderValue) AS TotalOrderValue
FROM Orders
GROUP BY CustomerID
HAVING SUM(OrderValue) >
(SELECT AVG(CustomerTotal)FROM
    (SELECT CustomerID,SUM(OrderValue) AS CustomerTotal
        FROM Orders GROUP BY CustomerID) AS CustomerTotals)
ORDER BY TotalOrderValue DESC;


-- Query 15: Customers with Above-Average Completed Orders
--
-- Business Question:
-- Which customers have placed more completed orders
-- than the average number of completed orders per customer?
--
-- Functions Used:
-- COUNT(), AVG()
--
-- Clauses Used:
-- WHERE, GROUP BY, ORDER BY
--
-- Query Type:
-- Nested Subquery
-- Correlated Subquery
-- Scalar Subquery
-- Aggregate Subquery

SELECT
    C.CustomerID,
    C.CustomerName,
    (SELECT COUNT(*)
        FROM Orders AS O
        WHERE O.CustomerID = C.CustomerID
        AND O.OrderStatus = 'Completed') AS CompletedOrders
FROM Customers AS C
WHERE
(SELECT COUNT(*)
    FROM Orders AS O
    WHERE O.CustomerID = C.CustomerID
    AND O.OrderStatus = 'Completed') >(SELECT AVG(CompletedOrderCount * 1.0)
    FROM(SELECT CustomerID,COUNT(*) AS CompletedOrderCount
        FROM Orders
        WHERE OrderStatus = 'Completed'
        GROUP BY CustomerID) AS CustomerCompletedOrders)
ORDER BY CompletedOrders DESC;