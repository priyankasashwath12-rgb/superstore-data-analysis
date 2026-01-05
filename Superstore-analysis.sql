CREATE DATABASE superstore_db;
USE superstore_db;
SELECT COUNT(*) FROM superstore;

-- Superstore Sales Analysis
-- Author: Priyanka
-- Dataset: Superstore


-- 1. View first 10 records
SELECT *
FROM superstore
LIMIT 10;


-- 2. Total sales, total profit, total quantity
SELECT 
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore;






DESCRIBE superstore;
SELECT `Order Date` FROM superstore LIMIT 5;

SELECT 
    YEAR(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS Year,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Year
ORDER BY Year;

-- 3. Monthly sales analysis
SELECT 
    Month(`Order Date`) AS Month,
    SUM(Sales) AS Monthly_Sales
FROM superstore
GROUP BY Month (`Order Date`)
ORDER BY Monthly_Sales DESC;

-- 4. Sales and profit by year
SELECT 
    YEAR(`Order Date`) AS Year,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY YEAR(`Order Date`)
ORDER BY Year;


-- 5. Region-wise sales and profit
SELECT 
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 6. Top 10 customers by sales
SELECT 
    `Customer Name`,
    SUM(CAST(Sales AS DECIMAL(10,2))) AS Total_Sales
FROM superstore
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;

DESCRIBE superstore;

-- 7. Product-wise profit analysis
SELECT 
    `Product Name`,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY `Product Name`
ORDER BY Total_Profit DESC
LIMIT 10;


-- 8. Discount impact on profit
SELECT 
    Discount,
    AVG(Profit) AS Avg_Profit
FROM superstore
GROUP BY Discount
ORDER BY Discount;


-- 9. Weekday vs Weekend sales
SELECT 
    CASE 
        WHEN DAYOFWEEK(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) IN (1, 7)
        THEN 'Weekend'
        ELSE 'Weekday'
    END AS Day_Type,
    SUM(CAST(Sales AS DECIMAL(10,2))) AS Total_Sales,
    SUM(CAST(Profit AS DECIMAL(10,2))) AS Total_Profit
FROM superstore
GROUP BY Day_Type;


-- 10. Average delivery time
SELECT 
    AVG(`Days for shipment`) AS Avg_Delivery_Days
FROM superstore;