# Step 1: Create Database
CREATE DATABASE ecommerce_sales;

USE ecommerce_sales;


---

# Step 2: Create Table
CREATE TABLE superstore (
    Row_ID INT,
    Order_ID VARCHAR(20),
    Order_Date DATE,
    Ship_Date DATE,
    Ship_Mode VARCHAR(50),
    Customer_ID VARCHAR(20),
    Customer_Name VARCHAR(100),
    Segment VARCHAR(50),
    Country VARCHAR(50),
    City VARCHAR(100),
    State VARCHAR(100),
    Postal_Code INT,
    Region VARCHAR(50),
    Product_ID VARCHAR(30),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Product_Name VARCHAR(255),
    Sales DECIMAL(10,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(10,2)
);

## Level 1 – Basic Queries

### 1. View all records
SELECT * FROM superstore;


### 2. Total number of records
SELECT COUNT(*) AS Total_Records
FROM superstore;


### 3. Total Sales
SELECT SUM(Sales) AS Total_Sales
FROM superstore;


### 4. Total Profit
SELECT SUM(Profit) AS Total_Profit
FROM superstore;


### 5. Average Sales
SELECT AVG(Sales) AS Average_Sales
FROM superstore;


### 6. Average Profit
SELECT AVG(Profit) AS Average_Profit
FROM superstore;


### 7. Highest Sale
SELECT MAX(Sales) AS Highest_Sale
FROM superstore;


### 8. Lowest Sale
SELECT MIN(Sales) AS Lowest_Sale
FROM superstore;


---

# Level 2 – GROUP BY

### 9. Sales by Category
SELECT Category,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;


### 10. Profit by Category

SELECT Category,
       SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;


### 11. Sales by Region
SELECT Region,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;


### 12. Sales by Segment
SELECT Segment,
       SUM(Sales) AS Sales
FROM superstore
GROUP BY Segment;


### 13. Profit by Segment
SELECT Segment,
       SUM(Profit) AS Profit
FROM superstore
GROUP BY Segment;


---

# Level 3 – Top Analysis

### 14. Top 10 Customers
SELECT Customer_Name,
       SUM(Sales) AS Sales
FROM superstore
GROUP BY Customer_Name
ORDER BY Sales DESC
LIMIT 10;


### 15. Top 10 Products
SELECT Product_Name,
       SUM(Sales) AS Sales
FROM superstore
GROUP BY Product_Name
ORDER BY Sales DESC
LIMIT 10;


### 16. Top 10 States
SELECT State,
       SUM(Sales) AS Sales
FROM superstore
GROUP BY State
ORDER BY Sales DESC
LIMIT 10;


### 17. Top 10 Cities
SELECT City,
       SUM(Sales) AS Sales
FROM superstore
GROUP BY City
ORDER BY Sales DESC
LIMIT 10;


---

# Level 4 – Business Analysis

### 18. Most Profitable Products

SELECT Product_Name,
       SUM(Profit) AS Profit
FROM superstore
GROUP BY Product_Name
ORDER BY Profit DESC
LIMIT 10;


### 19. Least Profitable Products
SELECT Product_Name,
       SUM(Profit) AS Profit
FROM superstore
GROUP BY Product_Name
ORDER BY Profit ASC
LIMIT 10;


### 20. Products with Loss
SELECT Product_Name,
       Profit
FROM superstore
WHERE Profit < 0;
### 21. Orders with High Discount
SELECT *
FROM superstore
WHERE Discount > 0.5;


### 22. Average Discount
SELECT AVG(Discount)
FROM superstore;


---

# Level 5 – Date Analysis

### 23. Monthly Sales
SELECT MONTH(Order_Date) AS Month,
       SUM(Sales) AS Sales
FROM superstore
GROUP BY MONTH(Order_Date)
ORDER BY Month;


### 24. Yearly Sales
SELECT YEAR(Order_Date) AS Year,
       SUM(Sales) AS Sales
FROM superstore
GROUP BY YEAR(Order_Date);


### 25. Monthly Profit

SELECT MONTH(Order_Date) AS Month,
       SUM(Profit) AS Profit
FROM superstore
GROUP BY MONTH(Order_Date);

