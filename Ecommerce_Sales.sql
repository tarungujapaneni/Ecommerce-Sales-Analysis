-- What is the overall performance of the business?

SELECT
    ROUND(SUM(Net_Sales), 2) AS Total_Sales,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    SUM(Quantity) AS Total_Units_Sold
FROM ecommerce_sales;

-- How much does a customer spend per order on average?

SELECT ROUND(SUM(Net_Sales)/COUNT(DISTINCT Order_ID),2) AS Average_Order_Value
FROM ecommerce_sales;

-- Which months generate the most sales?

SELECT 
     DATE_FORMAT(Order_Date,'%Y-%m') AS Month,
     ROUND(SUM(Net_Sales),2) AS Sales,
     COUNT(DISTINCT Order_ID) AS Orders
FROM ecommerce_sales
GROUP BY DATE_FORMAT(Order_Date,'%Y-%m')
ORDER BY MONTH;

-- Which product category performs best?

SELECT 
     Category,
     ROUND(SUM(Net_Sales),2) AS Sales,
     SUM(Quantity) AS Units_Sold
FROM ecommerce_sales
GROUP BY Category
ORDER BY Sales DESC;

-- Which products generate the most revenue?

SELECT 
     Product_Name,
     ROUND(SUM(Net_Sales),2) AS Sales
FROM ecommerce_sales
GROUP BY Product_Name
ORDER BY Sales DESC
LIMIT 10;

-- Top 10 Customers ----  Who are the company's highest-value customers?

SELECT
    Customer_ID,
    Customer_Name,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Net_Sales), 2) AS Total_Spending
FROM ecommerce_sales
GROUP BY Customer_ID, Customer_Name
ORDER BY Total_Spending DESC
LIMIT 10;

-- Which Indian states generate the most revenue?

SELECT
     State,
     COUNT(DISTINCT Order_ID) AS Total_Orders,
     ROUND(SUM(Net_Sales),2) AS Total_Sales
FROM ecommerce_sales
GROUP BY State
ORDER BY Total_Sales DESC;

-- Which payment method do customers prefer?

SELECT
    Payment_Method,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Net_Sales), 2) AS Total_Sales
FROM ecommerce_sales
GROUP BY Payment_Method
ORDER BY Total_Orders DESC;

-- What percentage of orders are completed, cancelled, or returned?

SELECT
    Order_Status,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(COUNT(DISTINCT Order_ID) * 100.0 /
        (SELECT COUNT(DISTINCT Order_ID)
         FROM ecommerce_sales),2) AS Order_Percentage
FROM ecommerce_sales
GROUP BY Order_Status;

-- Top 10 cities that generates the most revenue?

SELECT
    City,
    ROUND(SUM(Net_Sales), 2) AS Total_Sales
FROM ecommerce_sales
GROUP BY City
ORDER BY Total_Sales DESC
LIMIT 10;

-- Which age group generates the highest sales?

SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 60 THEN '46-60'
        ELSE 'Unknown'
    END AS Age_Group,
    COUNT(DISTINCT Customer_ID) AS Customers,
    ROUND(SUM(Net_Sales), 2) AS Total_Sales
FROM ecommerce_sales
GROUP BY Age_Group
ORDER BY Total_Sales DESC;

-- Which products sell the most units?

SELECT
    Product_Name,
    SUM(Quantity) AS Total_Units_Sold,
    ROUND(SUM(Net_Sales), 2) AS Total_Sales
FROM ecommerce_sales
GROUP BY Product_Name
ORDER BY Total_Units_Sold DESC
LIMIT 10;

-- Which products generate high revenue even though fewer units are sold?

SELECT
    Product_Name,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Net_Sales), 2) AS Total_Sales
FROM ecommerce_sales
GROUP BY Product_Name
HAVING SUM(Quantity) < 300
ORDER BY Total_Sales DESC;

