-- =====================================
-- Retail Business Analytics Project
-- Author: Saiteja
-- =====================================

USE retail_analytics;

-- =====================================
-- SALES ANALYSIS
-- =====================================

-- Q1 Total Sales

SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM samplesuperstore;

-- Q2 Sales by Region

SELECT Region,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM samplesuperstore
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Q3 Sales by Category

SELECT Category,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM samplesuperstore
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Q4 Top 10 States by Sales

SELECT State,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM samplesuperstore
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 10;


-- =====================================
-- PROFIT ANALYSIS
-- =====================================

-- Q5 Profit by Region

SELECT Region,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM samplesuperstore
GROUP BY Region
ORDER BY Total_Profit DESC;

-- Q6 Profit by Category

SELECT Category,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM samplesuperstore
GROUP BY Category
ORDER BY Total_Profit DESC;

-- Q7 Top 10 Most Profitable States

SELECT State,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM samplesuperstore
GROUP BY State
ORDER BY Total_Profit DESC
LIMIT 10;

-- Q8 Loss Making States

SELECT State,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM samplesuperstore
GROUP BY State
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;


-- =====================================
-- CUSTOMER ANALYSIS
-- =====================================

-- Q9 Customer Segment Sales

SELECT Segment,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM samplesuperstore
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- Q10 Customer Segment Profit

SELECT Segment,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM samplesuperstore
GROUP BY Segment
ORDER BY Total_Profit DESC;


-- =====================================
-- PRODUCT ANALYSIS
-- =====================================

-- Q11 Sales by Sub-Category

SELECT `Sub-Category`,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM samplesuperstore
GROUP BY `Sub-Category`
ORDER BY Total_Sales DESC;

-- Q12 Profit by Sub-Category

SELECT `Sub-Category`,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM samplesuperstore
GROUP BY `Sub-Category`
ORDER BY Total_Profit DESC;

-- Q13 Least Profitable Sub-Categories

SELECT `Sub-Category`,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM samplesuperstore
GROUP BY `Sub-Category`
ORDER BY Total_Profit ASC;


-- =====================================
-- DISCOUNT ANALYSIS
-- =====================================

-- Q14 Average Discount by Category

SELECT Category,
       ROUND(AVG(Discount),2) AS Avg_Discount
FROM samplesuperstore
GROUP BY Category
ORDER BY Avg_Discount DESC;

-- Q15 Discount vs Profit

SELECT Discount,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM samplesuperstore
GROUP BY Discount
ORDER BY Discount;


-- =====================================
-- GEOGRAPHICAL ANALYSIS
-- =====================================

-- Q16 Top 10 Cities by Sales

SELECT City,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM samplesuperstore
GROUP BY City
ORDER BY Total_Sales DESC
LIMIT 10;

-- Q17 Top 10 Cities by Profit

SELECT City,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM samplesuperstore
GROUP BY City
ORDER BY Total_Profit DESC
LIMIT 10;


-- =====================================
-- OPERATIONAL ANALYSIS
-- =====================================

-- Q18 Sales by Ship Mode

SELECT `Ship Mode`,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM samplesuperstore
GROUP BY `Ship Mode`
ORDER BY Total_Sales DESC;

-- Q19 Profit by Ship Mode

SELECT `Ship Mode`,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM samplesuperstore
GROUP BY `Ship Mode`
ORDER BY Total_Profit DESC;


-- =====================================
-- DATA VALIDATION
-- =====================================

-- Q20 Total Number of Records

SELECT COUNT(*) AS Total_Rows
FROM samplesuperstore;