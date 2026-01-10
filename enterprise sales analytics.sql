SHOW DATABASES;
USE enterprise_sales;
SHOW TABLES;
DESCRIBE sales;
SELECT COUNT(*) FROM sales;
SELECT year, SUM(sales) AS revenue
FROM sales
GROUP BY year
ORDER BY year;
SELECT year, ROUND(SUM(sales),2) AS revenue
FROM sales
GROUP BY year
ORDER BY year;
SELECT 
    year,
    ROUND(SUM(sales),2) AS revenue,
    ROUND(
        (SUM(sales) - LAG(SUM(sales)) OVER (ORDER BY year)) /
        LAG(SUM(sales)) OVER (ORDER BY year) * 100, 2
    ) AS yoy_growth_pct
FROM sales
GROUP BY year
ORDER BY year;
SELECT 
    region,
    ROUND(SUM(sales),2) AS revenue,
    ROUND(SUM(profit),2) AS profit,
    ROUND(AVG(profit_margin),2) AS avg_profit_margin
FROM sales
GROUP BY region
ORDER BY revenue DESC;
SELECT 
    product_name,
    ROUND(SUM(sales),2) AS revenue,
    ROUND(SUM(profit),2) AS profit
FROM sales
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10;
SELECT 
    category,
    sub_category,
    ROUND(SUM(sales),2) AS revenue,
    ROUND(SUM(profit),2) AS profit
FROM sales
GROUP BY category, sub_category
ORDER BY revenue DESC;
SELECT 
    discount,
    ROUND(SUM(sales),2) AS revenue,
    ROUND(SUM(profit),2) AS profit
FROM sales
GROUP BY discount
ORDER BY discount;
SELECT
    ROUND(SUM(sales),2) AS total_revenue,
    ROUND(SUM(profit),2) AS total_profit,
    ROUND(AVG(profit_margin),2) AS avg_profit_margin,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales;

