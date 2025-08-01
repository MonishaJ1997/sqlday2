CREATE DATABASE order_management_db;
USE order_management_db;
-- Step 3: Create the orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    total DECIMAL(10,2),
    order_date DATE,
    status VARCHAR(20),
    address TEXT
);

-- Step 4: Insert sample data
INSERT INTO orders VALUES
(1, 'Ravi Kumar',      1250.50, '2025-07-25', 'Delivered', 'Chennai'),
(2, 'Anita Sharma',    3000.00, '2025-07-28', 'Pending',   'Bangalore'),
(3, 'Ramesh R',        750.00,  '2025-07-30', NULL,        'Chennai'),
(4, 'Priya Das',       1550.00, '2025-07-26', 'Cancelled', 'Mumbai'),
(5, 'Rohit Mehra',     2200.00, '2025-07-31', 'Delivered', 'Delhi'),
(6, 'Meena Iyer',      500.00,  '2025-07-20', 'Delivered', 'Hyderabad'),
(7, 'Rajesh Pillai',   980.00,  '2025-07-29', 'Pending',   'Coimbatore'),
(8, 'Kiran Kumar',     1800.00, '2025-07-27', NULL,        'Pune'),
(9, 'Rahul Sinha',     2050.00, '2025-07-26', 'Delivered', 'Chennai'),
(10,'Sneha Thomas',    460.00,  '2025-07-22', 'Delivered', 'Kochi');
-- Step 5: Retrieve orders placed in the last 7 days (assuming today is 2025-08-01)
SELECT *
FROM orders
WHERE order_date BETWEEN '2025-07-25' AND '2025-08-01';
-- Step 6: Use LIKE for customer names starting with “R”
SELECT *
FROM orders
WHERE customer_name LIKE 'R%';
-- Step 7: Check for NULL status
SELECT *
FROM orders
WHERE status IS NULL;
-- Step 8: Use DISTINCT to list addresses
SELECT DISTINCT address
FROM orders;SELECT *
FROM orders
ORDER BY order_date DESC, total DESC;
