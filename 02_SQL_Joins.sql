-- =====================================================
-- PROJECT: SQL – BUSINESS OPERATIONS PERFORMANCE ANALYSIS
-- SECTION: SQL JOINs
-- DATABASE: BusinessOperationsAnalysis
-- PURPOSE: Exploring SQL JOIN techniques to answer
--          business and operational questions.
-- =====================================================

USE BusinessOperationsAnalysis;
GO

--Busines Qusestion 1 -Which customers placed orders,and what was the value of each order?
-- JOIN USED:
--Innerjoin

SELECT
    Customers.CustomerName,
    Orders.OrderID,
    Orders.OrderValue
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID;

    --With Aliases

    SELECT
    C.CustomerName,
    O.OrderID,
    O.OrderValue
FROM Customers AS C
INNER JOIN Orders AS O
    ON C.CustomerID = O.CustomerID;
    
    --Business question 2- Show all registered customers along with their order details, including customers who have not placed any orders.
    --JOIN USED:
    --Leftjoin

    SELECT
    C.CustomerName,
    O.OrderID,
    O.OrderValue
FROM Customers AS C
LEFT JOIN Orders AS O
    ON C.CustomerID = O.CustomerID;

    
    --Business Qstn-3-
    --Which customers have never placed an order?
    --JOIN USED:
    ----Antijoin using Leftjoin

    SELECT
    C.CustomerID,
    C.CustomerName
FROM Customers AS C
LEFT JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;


--Business Question-4
--Show all orders,including orders that don't have a matching customer record.
--JOIN USED:
--Rightjoin


SELECT
    C.CustomerName,
    O.OrderID,
    O.OrderValue
FROM Customers AS C
RIGHT JOIN Orders AS O
    ON C.CustomerID = O.CustomerID;


USE BusinessOperationsAnalysis;
GO


-- Business Qstn 5-
-- Show all customers and all orders, including unmatched records.
--JOIN USED:
--Full outer Join

SELECT
    C.CustomerID,
    C.CustomerName,
    O.OrderID,
    O.OrderValue
FROM Customers AS C
FULL OUTER JOIN Orders AS O
    ON C.CustomerID = O.CustomerID;


-- BUSINESS QUESTION-6-
-- What are all possible customer and operations staff combinations?
-- JOIN USED:
-- CROSS JOIN




SELECT
    C.CustomerName,
    S.StaffName,
    C.Region AS CustomerRegion,
    S.Region AS StaffRegion
FROM Customers AS C
CROSS JOIN OperationsStaff AS S;

USE BusinessOperationsAnalysis;
GO

-- BUSINESS QUESTION-8-:
-- Which customers belong to the same region?
-- JOIN USED:
-- SELF JOIN

SELECT
    C1.CustomerName AS Customer1,
    C2.CustomerName AS Customer2,
    C1.Region
FROM Customers AS C1
INNER JOIN Customers AS C2
    ON C1.Region = C2.Region
    AND C1.CustomerID < C2.CustomerID;

    -- BUSINESS QUESTION-9-
-- Which registered customers have placed at least one order?
-- JOIN USED:
-- LEFT SEMI JOIN using EXISTS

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
);

-- BUSINESS QUESTION-9-
-- Which orders have an order value greater than AED 5,000?
-- JOIN USED:
-- NON-EQUI JOIN

SELECT
    C.CustomerName,
    O.OrderID,
    O.OrderValue
FROM Customers AS C
INNER JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
    AND O.OrderValue > 5000;


-- BUSINESS QUESTION-10-
-- Which customers placed orders, and what is the delivery status and delivery cost of each order?
-- JOIN USED:
-- MULTIPLE-TABLE INNER JOIN

SELECT
    C.CustomerName,
    O.OrderID,
    O.OrderValue,
    D.DeliveryStatus,
    D.DeliveryCost
FROM Customers AS C
INNER JOIN Orders AS O
    ON C.CustomerID = O.CustomerID
INNER JOIN Deliveries AS D
    ON O.OrderID = D.OrderID;


    -- BUSINESS QUESTION-11-
-- Which orders do not have a corresponding delivery record?
-- JOIN USED:
-- ANTI-JOIN using NOT EXISTS

SELECT
    O.OrderID,
    O.OrderDate,
    O.OrderValue,
    O.OrderStatus
FROM Orders AS O
WHERE NOT EXISTS
(
    SELECT 1
    FROM Deliveries AS D
    WHERE D.OrderID = O.OrderID
);