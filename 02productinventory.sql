-- Step 1: Create the database
CREATE DATABASE product_db;

-- Step 2: Use the database
USE product_db;

-- Step 3: Create the products table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT,
    supplier VARCHAR(100),
    description TEXT
);
-- Step 4: Insert sample data
INSERT INTO products VALUES
(1, 'Smartphone X',      'Electronics', 899.99, 25, 'TechCorp',      'Latest model with OLED display'),
(2, 'Laptop Pro',        'Electronics', 1200.00, 10, 'TechCorp',      'High-performance laptop'),
(3, 'Washing Machine',   'Appliances',   999.00,  5, 'HomeGear',      NULL),
(4, 'Refrigerator',      'Appliances',  1500.00,  3, 'CoolTech',      'Double-door fridge'),
(5, 'Phone Case',        'Accessories',   99.00, 50, 'CoverMart',     'Shockproof case'),
(6, 'Bluetooth Speaker', 'Audio',        199.00,  0, 'SoundX',        'Portable and waterproof'),
(7, 'Headphones',        'Audio',        499.00, 15, 'SoundX',        NULL),
(8, 'Smartphone Lite',   'Electronics',  399.99,  0, 'TechCorp',      'Budget-friendly smartphone'),
(9, 'Gaming Monitor',    'Electronics',  5999.00, 7, 'DisplayMax',    '4K UHD 144Hz display'),
(10, 'Microwave Oven',   'Appliances',   450.00,  8, 'HomeGear',      'Convection mode available');
-- Step 5: List all products with price between 100 and 1000
SELECT name, category, price
FROM products
WHERE price BETWEEN 100 AND 1000;
-- Step 6: Find products with 'phone' in the name (case-insensitive)
SELECT *
FROM products
WHERE name LIKE '%phone%';

-- Step 7: Retrieve items with NULL description
SELECT *
FROM products
WHERE description IS NULL;

-- Step 8: List all DISTINCT suppliers
SELECT DISTINCT supplier
FROM products;
-- Step 9: Filter products where stock = 0 OR price > 5000
SELECT *
FROM products
WHERE stock = 0 OR price > 5000;
-- Step 10: Sort products by category, then price DESC
SELECT *
FROM products
ORDER BY category ASC;