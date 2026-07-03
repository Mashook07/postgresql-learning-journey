-- ==========================================
-- Stage 6: Practice Exercises & Solved Queries
-- ==========================================
-- In this stage, we apply constraints, filtering, sorting, 
-- and grouping to solve practice query challenges.

-- ------------------------------------------
-- Phase 1: Basic Clause Practice Questions
-- ------------------------------------------

-- Q1. Show the name and price of all products.
SELECT name, price FROM products;

-- Q2. Show all products where the category is 'Electronics'.
SELECT * FROM products WHERE category = 'Electronics';

-- Q3. Group products by category. Show each category once.
SELECT category FROM products GROUP BY category;

-- Q4. Show categories that have more than 1 product.
SELECT category, COUNT(*) FROM products
GROUP BY category
HAVING COUNT(*) > 1;

-- Q5. Show all products sorted by price in ascending order.
SELECT * FROM products ORDER BY price ASC;

-- Q6. Show only the first 3 products from the table.
SELECT * FROM products LIMIT 3;

-- Q7. Show product name as "Item_Name" and price as "Item_Price".
SELECT name AS Item_Name, price AS Item_Price FROM products;

-- Q8. Show all the unique categories from the products table.
SELECT DISTINCT category FROM products;


-- ------------------------------------------
-- Phase 2: Test 2 Advanced Practice Questions
-- ------------------------------------------

-- Q1. Display the name and price of the cheapest product in the entire table.
SELECT name, price FROM products
WHERE price = (SELECT MIN(price) FROM products);

-- Q2. Find the average price of products that belong to 'Home & Kitchen' or 'Fitness'.
SELECT category, AVG(price) AS avg_price
FROM products
WHERE category IN ('Home & Kitchen', 'Fitness')
GROUP BY category;

-- Q3. Show product names and stock quantity where product is available, stock > 50, and price != 299.
SELECT name, stock_quantity FROM products
WHERE is_available = TRUE
AND stock_quantity > 50
AND price != 299.00;

-- Q4. Find the most expensive product in each category.
SELECT category, MAX(price) AS max_price
FROM products
GROUP BY category; 

-- Q5. Show all unique categories in uppercase, sorted in descending order.
SELECT DISTINCT UPPER(category) AS category_upper
FROM products
ORDER BY category_upper DESC;

