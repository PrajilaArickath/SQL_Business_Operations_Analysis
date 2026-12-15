-- =====================================================
-- PROJECT: SQL – BUSINESS OPERATIONS PERFORMANCE ANALYSIS
-- SECTION: Database and Table Setup
-- DATABASE: BusinessOperationsAnalysis
-- PURPOSE:
-- Creating database tables, defining relationships,setting constraints, and populating sample data.
-- DATA: Fictional and synthetically generated data
-- PERIOD: 2025
-- =====================================================


Create DATABASE BusinessOperationsAnalysis;

create table Customers(CustomerID INT PRIMARY KEY,CustomerName varchar(100),CustomerType varchar(50),Region varchar(20));
INSERT INTO Customers
    (CustomerID, CustomerName, CustomerType, Region)
VALUES
    (1001, 'Ahmed Trading LLC', 'Business', 'North'),
    (1002, 'Sara Mohammed', 'Individual', 'South'),
    (1003, 'Fujairah Electronics LLC', 'Business', 'East'),
    (1004, 'Omar Hassan', 'Individual', 'West'),
    (1005, 'Gulf Distribution LLC', 'Business', 'North'),
    (1006, 'Fatima Ali', 'Individual', 'East'),
    (1007, 'Al Noor Supplies LLC', 'Business', 'South'),
    (1008, 'Khalid Ibrahim', 'Individual', 'West'),
    (1009, 'Emirates Tech Trading', 'Business', 'East'),
    (1010, 'Maryam Ahmed', 'Individual', 'North');
    Select * from Customers;
    INSERT INTO Customers
    (CustomerID, CustomerName, CustomerType, Region)
VALUES
    (1011, 'Al Noor Trading LLC', 'Business', 'North'),
    (1012, 'Sara Mohammed', 'Individual', 'South'),
    (1013, 'Gulf Electronics LLC', 'Business', 'East'),
    (1014, 'Ahmed Hassan', 'Individual', 'West'),
    (1015, 'Emirates Distribution LLC', 'Business', 'North'),
    (1016, 'Fatima Ali', 'Individual', 'East'),
    (1017, 'Blue Star Supplies LLC', 'Business', 'South'),
    (1018, 'Omar Ibrahim', 'Individual', 'West'),
    (1019, 'Desert Gate Trading LLC', 'Business', 'East'),
    (1020, 'Maryam Khalid', 'Individual', 'North'),
    (1021, 'Royal Tech Solutions LLC', 'Business', 'South'),
    (1022, 'Khalid Mansoor', 'Individual', 'West'),
    (1023, 'Fujairah Commercial Supplies LLC', 'Business', 'East'),
    (1024, 'Aisha Rahman', 'Individual', 'North'),
    (1025, 'Golden Horizon Trading LLC', 'Business', 'South'),
    (1026, 'Yousef Abdullah', 'Individual', 'East'),
    (1027, 'Prime Office Equipment LLC', 'Business', 'West'),
    (1028, 'Noura Saeed', 'Individual', 'North'),
    (1029, 'Al Safa Electronics LLC', 'Business', 'South'),
    (1030, 'Ibrahim Farooq', 'Individual', 'East'),
    (1031, 'Modern Link Distribution LLC', 'Business', 'West'),
    (1032, 'Huda Mahmoud', 'Individual', 'North'),
    (1033, 'Crescent Business Supplies LLC', 'Business', 'East'),
    (1034, 'Rashid Salem', 'Individual', 'South'),
    (1035, 'Vertex Technology Trading LLC', 'Business', 'West'),
    (1036, 'Layla Nasser', 'Individual', 'North'),
    (1037, 'Gulf Star Distribution LLC', 'Business', 'East'),
    (1038, 'Mariam Faisal', 'Individual', 'South'),
    (1039, 'Bright Future Electronics LLC', 'Business', 'West'),
    (1040, 'Hassan Kareem', 'Individual', 'North'),
    (1041, 'Al Waha Trading LLC', 'Business', 'East'),
    (1042, 'Noor Ahmed', 'Individual', 'South'),
    (1043, 'Eastern Gate Supplies LLC', 'Business', 'West'),
    (1044, 'Salma Yasin', 'Individual', 'North'),
    (1045, 'Silver Line Commercial LLC', 'Business', 'South'),
    (1046, 'Tariq Mahmood', 'Individual', 'East'),
    (1047, 'Future Point Technology LLC', 'Business', 'West'),
    (1048, 'Reem Khalifa', 'Individual', 'North'),
    (1049, 'Al Manara Distribution LLC', 'Business', 'East'),
    (1050, 'Zainab Omar', 'Individual', 'South'),
    (1051, 'Nexus Office Solutions LLC', 'Business', 'West'),
    (1052, 'Salim Rashid', 'Individual', 'North'),
    (1053, 'Coastal Electronics Trading LLC', 'Business', 'South'),
    (1054, 'Amna Ibrahim', 'Individual', 'East'),
    (1055, 'United Gulf Supplies LLC', 'Business', 'West'),
    (1056, 'Bilal Hassan', 'Individual', 'North'),
    (1057, 'Smart Choice Distribution LLC', 'Business', 'East'),
    (1058, 'Dina Khalid', 'Individual', 'South'),
    (1059, 'Horizon Tech Trading LLC', 'Business', 'West'),
    (1060, 'Saeed Ahmed', 'Individual', 'North'),
    (1061, 'Al Fajr Commercial LLC', 'Business', 'South'),
    (1062, 'Rania Mahmoud', 'Individual', 'East'),
    (1063, 'Pioneer Office Supplies LLC', 'Business', 'West'),
    (1064, 'Adnan Yusuf', 'Individual', 'North'),
    (1065, 'National Electronics Trading LLC', 'Business', 'East'),
    (1066, 'Lina Faris', 'Individual', 'South'),
    (1067, 'Prime Gulf Distribution LLC', 'Business', 'West'),
    (1068, 'Maha Saeed', 'Individual', 'North'),
    (1069, 'Al Buraq Trading LLC', 'Business', 'East'),
    (1070, 'Faisal Nadeem', 'Individual', 'South'),
    (1071, 'Tech Bridge Solutions LLC', 'Business', 'West'),
    (1072, 'Ruqayya Hassan', 'Individual', 'North'),
    (1073, 'Global Link Supplies LLC', 'Business', 'South'),
    (1074, 'Imran Khalid', 'Individual', 'East'),
    (1075, 'Eastern Horizon Trading LLC', 'Business', 'West'),
    (1076, 'Hanan Abdullah', 'Individual', 'North'),
    (1077, 'Al Reef Electronics LLC', 'Business', 'East'),
    (1078, 'Majid Farooq', 'Individual', 'South'),
    (1079, 'Summit Commercial Supplies LLC', 'Business', 'West'),
    (1080, 'Abeer Nasser', 'Individual', 'North'),
    (1081, 'Gulf Innovation Trading LLC', 'Business', 'South'),
    (1082, 'Waleed Salem', 'Individual', 'East'),
    (1083, 'Al Zahra Distribution LLC', 'Business', 'West'),
    (1084, 'Sana Ibrahim', 'Individual', 'North'),
    (1085, 'Digital Edge Solutions LLC', 'Business', 'East'),
    (1086, 'Hamza Rahman', 'Individual', 'South'),
    (1087, 'Coastal Business Trading LLC', 'Business', 'West'),
    (1088, 'Mona Yasin', 'Individual', 'North'),
    (1089, 'Al Qamar Supplies LLC', 'Business', 'South'),
    (1090, 'Nabil Ahmed', 'Individual', 'East'),
    (1091, 'Vision Tech Distribution LLC', 'Business', 'West'),
    (1092, 'Farah Mahmoud', 'Individual', 'North'),
    (1093, 'Gulf Enterprise Trading LLC', 'Business', 'East'),
    (1094, 'Ziad Hassan', 'Individual', 'South'),
    (1095, 'Blue Horizon Commercial LLC', 'Business', 'West'),
    (1096, 'Rima Khalid', 'Individual', 'North'),
    (1097, 'Al Mustaqbal Supplies LLC', 'Business', 'South'),
    (1098, 'Nasser Ibrahim', 'Individual', 'East'),
    (1099, 'Vertex Gulf Trading LLC', 'Business', 'West'),
    (1100, 'Hiba Farooq', 'Individual', 'North');

    select count(*) As TotalCustomers from Customers;

    CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE,
    CustomerID INT,
    Region VARCHAR(20),
    OrderValue DECIMAL(12,2),
    OrderStatus VARCHAR(30),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID));

    select * from Orders;

    SELECT COUNT(*) AS TotalCustomers
FROM Customers;
SELECT DB_NAME() AS CurrentDatabase;
USE BusinessOperationsAnalysis;
GO
SELECT COUNT(*) AS TotalOrders
FROM Orders;

USE BusinessOperationsAnalysis;
GO

select * from Orders;
SELECT COUNT(*) AS TotalOrders
FROM Orders;
USE BusinessOperationsAnalysis;
GO

CREATE TABLE Deliveries (
    DeliveryID INT PRIMARY KEY,
    OrderID INT,
    DispatchDate DATE,
    ExpectedDeliveryDate DATE,
    DeliveryDate DATE,
    DeliveryStatus VARCHAR(30),
    DeliveryCost DECIMAL(10,2),

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID)
);
use BusinessOperationsAnalysis; 
go
Select count(*) as Totaldeliveries from Deliveries;
USE BusinessOperationsAnalysis;
GO

INSERT INTO Deliveries
(
    DeliveryID,
    OrderID,
    DispatchDate,
    ExpectedDeliveryDate,
    DeliveryDate,
    DeliveryStatus,
    DeliveryCost
)
SELECT
    OrderID + 2000,
    OrderID,

    CASE
        WHEN OrderStatus = 'Cancelled' THEN NULL
        ELSE DATEADD(DAY, 1, OrderDate)
    END,

    CASE
        WHEN OrderStatus = 'Cancelled' THEN NULL
        ELSE DATEADD(DAY, 5, OrderDate)
    END,

    CASE
        WHEN OrderStatus <> 'Completed' THEN NULL
        WHEN OrderID % 5 = 0
            THEN DATEADD(DAY, 7, OrderDate)
        WHEN OrderID % 5 = 1
            THEN DATEADD(DAY, 4, OrderDate)
        ELSE DATEADD(DAY, 5, OrderDate)
    END,

    CASE
        WHEN OrderStatus = 'Cancelled' THEN 'Cancelled'
        WHEN OrderStatus = 'Pending' THEN 'In Transit'
        WHEN OrderID % 5 = 0 THEN 'Delayed'
        ELSE 'Delivered'
    END,

    CASE
        WHEN OrderStatus = 'Cancelled' THEN 0
        ELSE 25 + (OrderID % 8) * 5
    END

FROM Orders;
USE BusinessOperationsAnalysis;
GO

SELECT name
FROM sys.tables;


CREATE TABLE OperationsStaff (
    StaffID INT PRIMARY KEY,
    StaffName VARCHAR(100),
    Department VARCHAR(50),
    Region VARCHAR(20)
);

USE BusinessOperationsAnalysis;
GO

INSERT INTO OperationsStaff
    (StaffID, StaffName, Department, Region)
VALUES
(2001, 'Ahmed Hassan', 'Logistics', 'North'),
(2002, 'Fatima Mohammed', 'Operations', 'South'),
(2003, 'Omar Khalid', 'Customer Service', 'East'),
(2004, 'Sara Ibrahim', 'Logistics', 'West'),
(2005, 'Khalid Ahmed', 'Operations', 'North'),
(2006, 'Maryam Ali', 'Customer Service', 'South'),
(2007, 'Hassan Abdullah', 'Warehouse', 'East'),
(2008, 'Aisha Salem', 'Logistics', 'West'),
(2009, 'Yousef Rashid', 'Operations', 'North'),
(2010, 'Noor Hassan', 'Warehouse', 'South'),
(2011, 'Mariam Khalfan', 'Customer Service', 'East'),
(2012, 'Salem Ahmed', 'Logistics', 'West'),
(2013, 'Reem Khalid', 'Operations', 'North'),
(2014, 'Ibrahim Saeed', 'Warehouse', 'South'),
(2015, 'Huda Mohammed', 'Customer Service', 'East'),
(2016, 'Rashid Ali', 'Logistics', 'West'),
(2017, 'Latifa Hassan', 'Operations', 'North'),
(2018, 'Majid Ibrahim', 'Warehouse', 'South'),
(2019, 'Amna Khalid', 'Customer Service', 'East'),
(2020, 'Saeed Abdullah', 'Operations', 'West');

select count(*) as TotalStaff from OperationsStaff;

USE BusinessOperationsAnalysis;
GO

SELECT 'Customers' AS TableName, COUNT(*) AS TotalRecords
FROM Customers

UNION ALL

SELECT 'Orders', COUNT(*)
FROM Orders

UNION ALL

SELECT 'Deliveries', COUNT(*)
FROM Deliveries

UNION ALL

SELECT 'OperationsStaff', COUNT(*)
FROM OperationsStaff;