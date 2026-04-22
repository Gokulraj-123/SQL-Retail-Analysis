-- Total Revenue
SELECT SUM(Quantity * UnitPrice) AS Total_Revenue
FROM retail;

-- Top 10 Products
SELECT Description, SUM(Quantity) AS Total_Sold
FROM retail
GROUP BY Description
ORDER BY Total_Sold DESC
LIMIT 10;

-- Monthly Revenue Trend
SELECT DATE_FORMAT(InvoiceDate, '%Y-%m') AS Month,
       SUM(Quantity * UnitPrice) AS Revenue
FROM retail
GROUP BY Month
ORDER BY Month;

-- Top Customers
SELECT CustomerID, SUM(Quantity * UnitPrice) AS Total_Spent
FROM retail
GROUP BY CustomerID
ORDER BY Total_Spent DESC
LIMIT 10;

-- Country-wise Revenue
SELECT Country, SUM(Quantity * UnitPrice) AS Revenue
FROM retail
GROUP BY Country
ORDER BY Revenue DESC;

-- Average Order Value per Customer
SELECT CustomerID, AVG(Quantity * UnitPrice) AS Avg_Order_Value
FROM retail
GROUP BY CustomerID;

-- Most Frequent Customers
SELECT CustomerID, COUNT(InvoiceNo) AS Orders_Count
FROM retail
GROUP BY CustomerID
ORDER BY Orders_Count DESC;

-- Highest Value Transaction
SELECT *
FROM retail
ORDER BY (Quantity * UnitPrice) DESC
LIMIT 1;