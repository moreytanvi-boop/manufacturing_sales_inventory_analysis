CREATE DATABASE ManufacturingDB;
USE ManufacturingDB;
SHOW DATABASES;
USE ManufacturingDB;

CREATE TABLE Customers (
    Customer_ID VARCHAR(10) PRIMARY KEY,
    Customer_Name VARCHAR(50),
    City VARCHAR(50)
);
SHOW TABLES;
INSERT INTO Customers VALUES
('C101', 'Rahul', 'Nagpur'),
('C102', 'Amit', 'Pune'),
('C103', 'Priya', 'Mumbai'),
('C104', 'Sneha', 'Hyderabad'),
('C105', 'Rohit', 'Delhi'),
('C106', 'Pooja', 'Chandrapur'),
('C107', 'Neha', 'Wardha'),
('C108', 'Karan', 'Nagpur'),
('C109', 'Anjali', 'Pune'),
('C110', 'Vikas', 'Mumbai');
SELECT * from Customers;
SELECT COUNT(*) AS Total_Customers
FROM Customers;
USE ManufacturingDB;

CREATE TABLE Products (
    Product_ID VARCHAR(10) PRIMARY KEY,
    Product_Name VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);
NSERT INTO Products VALUES
('P101', 'Steel Rod', 'Raw Material', 500),
('P102', 'Iron Sheet', 'Raw Material', 800),
('P103', 'Metal Pipe', 'Hardware', 650),
('P104', 'Steel Plate', 'Hardware', 900),
('P105', 'Metal Bolt', 'Fasteners', 50),
('P106', 'Metal Nut', 'Fasteners', 30),
('P107', 'Steel Wire', 'Raw Material', 400),
('P108', 'Metal Frame', 'Components', 1200),
('P109', 'Steel Box', 'Components', 1500),
('P110', 'Metal Handle', 'Hardware', 200);
SELECT * FROM Products;
USE ManufacturingDB;

CREATE TABLE Sales (
    Order_ID VARCHAR(10) PRIMARY KEY,
    Order_Date DATE,
    Product_ID VARCHAR(10),
    Customer_ID VARCHAR(10),
    Quantity INT,
    Price DECIMAL(10,2),
    Total_Sales DECIMAL(12,2),

    FOREIGN KEY (Product_ID)
    REFERENCES Products(Product_ID),

    FOREIGN KEY (Customer_ID)
    REFERENCES Customers(Customer_ID)
);

SHOW TABLES;
DESCRIBE Sales;
SELECT * FROM Sales;

SELECT COUNT(*) AS Total_Orders
FROM Sales;
SELECT SUM(Total_Sales) AS Total_Revenue
FROM Sales;
SELECT SUM(Quantity) AS Total_Quantity_Sold
FROM Sales;
SELECT 
    p.Product_Name,
    SUM(s.Total_Sales) AS Product_Revenue
FROM Sales s
JOIN Products p
ON s.Product_ID = p.Product_ID
GROUP BY p.Product_Name
ORDER BY Product_Revenue DESC;
USE ManufacturingDB;

CREATE TABLE Inventory (
    Product_ID VARCHAR(10) PRIMARY KEY,
    Product_Name VARCHAR(50),
    Stock INT,
    Reorder_Level INT,
    Stock_Status VARCHAR(20),

    FOREIGN KEY (Product_ID)
    REFERENCES Products(Product_ID)
);

SHOW TABLES;
SELECT * FROM Inventory;
SELECT *
FROM Inventory
WHERE Stock_Status = 'Low Stock';
SELECT Product_Name, Stock, Reorder_Level
FROM Inventory
WHERE Stock < Reorder_Level;
SELECT COUNT(*) AS Low_Stock_Products
FROM Inventory
WHERE Stock < Reorder_Level;
 ManufacturingDB;

CREATE TABLE Production (
    Production_ID VARCHAR(10) PRIMARY KEY,
    Product_ID VARCHAR(10),
    Units_Produced INT,
    Defective_Units INT,
    Good_Units INT,
    Defect_Percentage DECIMAL(10,2),

    FOREIGN KEY (Product_ID)
    REFERENCES Products(Product_ID)
);

SHOW TABLES;
SELECT * FROM Production;
SELECT SUM(Units_Produced) AS Total_Produced
FROM Production;
SELECT SUM(Defective_Units) AS Total_Defective
FROM Production;
SELECT SUM(Good_Units) AS Total_Good_Units
FROM Production;
SELECT
ROUND(
    (SUM(Defective_Units) / SUM(Units_Produced)) * 100,
    2
) AS Overall_Defect_Percentage
FROM Production;
SELECT
    p.Product_Name,
    SUM(pr.Units_Produced) AS Total_Produced,
    SUM(pr.Defective_Units) AS Total_Defective,
    SUM(pr.Good_Units) AS Total_Good
FROM Production pr
JOIN Products p
ON pr.Product_ID = p.Product_ID
GROUP BY p.Product_Name;
SELECT
    c.Customer_Name,
    c.City,
    SUM(s.Total_Sales) AS Total_Purchase
FROM Sales s
JOIN Customers c
ON s.Customer_ID = c.Customer_ID
GROUP BY c.Customer_Name, c.City
ORDER BY Total_Purchase DESC;
SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Sales_Month,
    SUM(Total_Sales) AS Monthly_Revenue
FROM Sales
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Sales_Month;
SELECT
    p.Product_Name,
    SUM(s.Quantity) AS Total_Quantity_Sold,
    SUM(s.Total_Sales) AS Total_Revenue
FROM Sales s
JOIN Products p
ON s.Product_ID = p.Product_ID
GROUP BY p.Product_Name
ORDER BY Total_Revenue DESC
LIMIT 5;
SELECT
    (SELECT SUM(Total_Sales) FROM Sales) AS Total_Revenue,
    (SELECT COUNT(*) FROM Sales) AS Total_Orders,
    (SELECT SUM(Quantity) FROM Sales) AS Total_Quantity_Sold,
    (SELECT SUM(Units_Produced) FROM Production) AS Total_Production,
    (SELECT SUM(Defective_Units) FROM Production) AS Total_Defective;


