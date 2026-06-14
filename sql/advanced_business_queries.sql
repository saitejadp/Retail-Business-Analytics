-- Top 5 States by Profit

SELECT State,
       ROUND(SUM(Profit),2) AS Total_Profit,
       RANK() OVER(ORDER BY SUM(Profit) DESC) AS Profit_Rank
FROM samplesuperstore
GROUP BY State;

-- Top 5 Customers by Sales

SELECT `Customer Name`,
       ROUND(SUM(Sales),2) AS Total_Sales,
       RANK() OVER(ORDER BY SUM(Sales) DESC) AS Sales_Rank
FROM samplesuperstore
GROUP BY `Customer Name`;

-- Running Sales Contribution by Region

SELECT Region,
       ROUND(SUM(Sales),2) AS Sales
FROM samplesuperstore
GROUP BY Region
ORDER BY Sales DESC;