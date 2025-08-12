
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50),
    JoinDate DATE
);


CREATE TABLE Cars (
    CarID INT PRIMARY KEY,
    Model VARCHAR(50),
    Brand VARCHAR(50),
    Year INT,
    Price DECIMAL(15,2),
    Color VARCHAR(30),
    InventoryCount INT
);


CREATE TABLE Salespersons (
    SalespersonID INT PRIMARY KEY,
    Name VARCHAR(100),
    Department VARCHAR(50),
    HireDate DATE
);


CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    CustomerID INT,
    CarID INT,
    SaleDate DATE,
    SalePrice DECIMAL(15,2),
    SalespersonID INT
);


CREATE TABLE ServiceRecords (
    RecordID INT PRIMARY KEY,
    CarID INT,
    ServiceDate DATE,
    ServiceType VARCHAR(100),
    Cost DECIMAL(15,2),
    TechnicianID INT
);



-- Aggregate Functions


-- 1. Total number of customers
SELECT COUNT(*) AS Total_Customers
FROM Customers;

-- 2. Average sale price of all car sales
SELECT AVG(SalePrice) AS Avg_Sale_Price
FROM Sales;

-- 3. Most expensive car ever sold
SELECT MAX(SalePrice) AS Max_Sale_Price
FROM Sales;

-- 4. Total inventory count of all cars in the showroom
SELECT SUM(InventoryCount) AS Total_Inventory
FROM Cars;

-- 5. Earliest and most recent sale dates
SELECT MIN(SaleDate) AS Earliest_Sale, MAX(SaleDate) AS Latest_Sale
FROM Sales;



-- GROUP BY 


-- 1. Group cars by brand and count how many models each brand has
SELECT Brand, COUNT(Model) AS Model_Count
FROM Cars
GROUP BY Brand;

-- 2. Calculate the total sales amount for each salesperson
SELECT SalespersonID, SUM(SalePrice) AS Total_Sales
FROM Sales
GROUP BY SalespersonID;

-- 3. Find the average sale price for each car model
SELECT CarID, AVG(SalePrice) AS Avg_Sale_Price
FROM Sales
GROUP BY CarID;

-- 4. For each service type, find the average service cost
SELECT ServiceType, AVG(Cost) AS Avg_Service_Cost
FROM ServiceRecords
GROUP BY ServiceType;

-- 5. Find the count of cars by brand and color combination
SELECT Brand, Color, COUNT(*) AS Car_Count
FROM Cars
GROUP BY Brand, Color;


-- HAVING Clause

-- 1. Identify brands that offer more than five different car models
SELECT Brand, COUNT(DISTINCT Model) AS Model_Count
FROM Cars
GROUP BY Brand
HAVING COUNT(DISTINCT Model) > 5;

-- 2. List car models that have been sold more than 10 times
SELECT CarID, COUNT(*) AS Sale_Count
FROM Sales
GROUP BY CarID
HAVING COUNT(*) > 10;

-- 3. Find salespersons whose average sale price is greater than 50,000
SELECT SalespersonID, AVG(SalePrice) AS Avg_Sale
FROM Sales
GROUP BY SalespersonID
HAVING AVG(SalePrice) > 50000;

-- 4. Identify months that had more than 20 sales
SELECT MONTH(SaleDate) AS Sale_Month, COUNT(*) AS Total_Sales
FROM Sales
GROUP BY MONTH(SaleDate)
HAVING COUNT(*) > 20;

-- 5. Find service types where the average cost is greater than 500
SELECT ServiceType, AVG(Cost) AS Avg_Cost
FROM ServiceRecords
GROUP BY ServiceType
HAVING AVG(Cost) > 500;
