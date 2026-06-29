-- ==========================================
-- Stage 5: Data Aggregation & Grouping (DQL)
-- ==========================================
-- In this stage, we learn how to summarize data using Grouping 
-- and Aggregate Functions (like COUNT, SUM, AVG, MIN, MAX).

-- 1. Simple selections
SELECT name, price FROM products;

-- 2. Group by Category to get distinct categories
-- A basic group by collapses rows with identical category values.
SELECT category 
FROM products 
GROUP BY category;

-- 3. Advanced Aggregation & Grouping
-- Here, we compute metrics for each product category:
--   - COUNT(*) gets the number of products in each category
--   - AVG(price) gets the average price, rounded to 2 decimal places
--   - SUM(stock_quantity) gets the total inventory items in stock
SELECT 
    category,
    COUNT(*) AS total_products,
    ROUND(AVG(price), 2) AS average_price,
    SUM(stock_quantity) AS total_stock
FROM products
GROUP BY category
ORDER BY total_stock DESC;
