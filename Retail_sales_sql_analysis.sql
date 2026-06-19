#Create database
CREATE DATABASE IF NOT EXISTS retail_sales;
USE retail_sales;

SELECT * FROM superstore LIMIT 10;

SELECT COUNT(*) AS total_records FROM superstore;

#Total Sales and Profit
SELECT SUM(Sales) AS Total_Sales,
       SUM(Profit) AS Total_Profit
FROM superstore;

#Total Quantity
SELECT SUM(Quantity) AS Total_Quantity
FROM superstore;

#Total Orders
SELECT COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore;

#Total Sales by Region
SELECT Region,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

#Total Profit by Market
SELECT Market,
       SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Market
ORDER BY Total_Profit DESC;

#Total Profit by Region
SELECT Region,
       SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Profit DESC;

#Total Sales by Product
SELECT Product,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Product
ORDER BY Total_Sales DESC;

#Total Profit by Product
SELECT Product,
       SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Product
ORDER BY Total_Profit DESC;

#Total Sales by Segment
SELECT Segment,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;

#Total Sales by Market
SELECT Market,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Market
ORDER BY Total_Sales DESC;

#Top 10 Products
SELECT `Product Name`,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;