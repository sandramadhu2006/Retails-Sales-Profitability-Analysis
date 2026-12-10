
-- PROJECT: Retail Sales & Profitability Analysis
-- DATASET: Sample Superstore
-- DATABASE TABLE: superstore

-- 1. Overall Business Performance
SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) AS Profit_Margin
FROM superstore;


-- 2. Category-wise Performance
SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;


-- 3. Regional Performance
SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;


-- 4. Yearly Sales and Profit Trends
SELECT
    strftime('%Y', order_date) AS Year,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Year
ORDER BY Year;


-- 5. Top 10 Loss-making Products
SELECT
    product_name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY product_name
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC
LIMIT 10;


-- 6. Top 10 Most Profitable Products
SELECT
    product_name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY product_name
ORDER BY Total_Profit DESC
LIMIT 10;


-- 7. Sub-category Performance
SELECT
    sub_category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY sub_category
ORDER BY Total_Profit DESC;
