-- ====================================================================
-- E-COMMERCE SALES ANALYSIS PROJECT
-- RELATIONAL DATABASE ANALYTICAL QUERIES
-- ====================================================================

USE ecommerce_db;

-- --------------------------------------------------------------------
-- QUERY 1: Monthly Revenue Trend (Time-Series Analysis)
-- --------------------------------------------------------------------
SELECT 
    OrderYear, 
    OrderMonth, 
    COUNT(OrderID) AS TotalOrders,
    ROUND(SUM(SalesAmount), 2) AS MonthlyRevenue
FROM sales_data
GROUP BY OrderYear, OrderMonth
ORDER BY 
    OrderYear,
    CASE OrderMonth 
        WHEN 'January' THEN 1 WHEN 'February' THEN 2 WHEN 'March' THEN 3 
        WHEN 'April' THEN 4 WHEN 'May' THEN 5 WHEN 'June' THEN 6 
        WHEN 'July' THEN 7 WHEN 'August' THEN 8 WHEN 'September' THEN 9 
        WHEN 'October' THEN 10 WHEN 'November' THEN 11 WHEN 'December' THEN 12 
    END;


-- --------------------------------------------------------------------
-- QUERY 2: Customer Segmentation (Top 10 VIP Customers by Lifetime Value)
-- --------------------------------------------------------------------
SELECT 
    CustomerID, 
    COUNT(OrderID) AS PurchaseCount, 
    ROUND(SUM(SalesAmount), 2) AS LifetimeValue
FROM sales_data
GROUP BY CustomerID
ORDER BY LifetimeValue DESC
LIMIT 10;


-- --------------------------------------------------------------------
-- QUERY 3: Discount Impact Analysis (Conditional Revenue Evaluation)
-- --------------------------------------------------------------------
SELECT 
    CASE 
        WHEN Discount > 0 THEN 'Discount Applied' 
        ELSE 'Full Price' 
    END AS SalesType,
    COUNT(OrderID) AS TotalOrders,
    ROUND(SUM(SalesAmount), 2) AS TotalRevenue,
    ROUND(AVG(SalesAmount), 2) AS AverageOrderValue
FROM sales_data
GROUP BY CASE 
        WHEN Discount > 0 THEN 'Discount Applied' 
        ELSE 'Full Price' 
    END;


-- --------------------------------------------------------------------
-- QUERY 4: Average Order Value (AOV) by Geographic Region
-- --------------------------------------------------------------------
SELECT 
    City, 
    COUNT(OrderID) AS TotalOrders,
    ROUND(SUM(SalesAmount), 2) AS TotalRevenue,
    ROUND(AVG(SalesAmount), 2) AS AverageOrderValue
FROM sales_data
GROUP BY City
ORDER BY AverageOrderValue DESC;