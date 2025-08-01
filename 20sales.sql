CREATE DATABASE retail_sales_db;
USE retail_sales_db;
-- Step 3: Create the sales table
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT,
    sale_date DATE
);
-- Step 4: Insert sample data
INSERT INTO sales VALUES
(1, 'iPhone 14 Pro',       'Electronics', 1200.00,  1, '2025-07-30'),
(2, 'Samsung Pro Monitor', 'Electronics', 850.00,   2, '2025-07-28'),
(3, 'Dell Laptop',         'Computers',   700.00,   3, '2025-07-29'),
(4, 'Pro Fitness Treadmill','Fitness',    950.00,   2, '2025-07-26'),
(5, 'Notebook',            'Stationery',  50.00,    5, '2025-07-27'),
(6, 'MacBook Pro',         'Computers',   1500.00,  1, '2025-07-31'),
(7, 'Running Shoes',       'Footwear',    120.00,   NULL, '2025-07-25'),
(8, 'Wireless Pro Mouse',  'Accessories', 620.00,   2, '2025-07-24'),
(9, 'LED Bulb',            'Home',        150.00,   4, '2025-07-22'),
(10,'Printer Pro 3000',    'Electronics', 530.00,   2, '2025-07-23');
-- Step 5: Filter items with price > 500 and quantity >= 2
SELECT *
FROM sales
WHERE price > 500 AND quantity >= 2;
-- Step 6: Use LIKE to find items containing "Pro"
SELECT *
FROM sales
WHERE item_name LIKE '%Pro%';
-- Step 7: Check for NULL in quantity
SELECT *
FROM sales
WHERE quantity IS NULL;
-- Step 8: DISTINCT categories
SELECT DISTINCT category
FROM sales;

-- Step 9: Sort by sale_date DESC, price DESC
SELECT *
FROM sales
ORDER BY sale_date DESC, price DESC;

