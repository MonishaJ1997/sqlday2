CREATE DATABASE feedback_db;
-- Step 2: Use the database
USE feedback_db;

-- Step 3: Create the feedback table
CREATE TABLE feedback (
    feedback_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    rating INT,
    comment TEXT,
    product VARCHAR(100),
    submitted_date DATE
);

-- Step 4: Insert sample data
INSERT INTO feedback VALUES
(1, 'Arjun Mehta',     5, 'Excellent Smartphone performance', 'Smartphone', '2025-07-20'),
(2, 'Priya Verma',     4, 'Smartphone is good but battery is slow', 'Smartphone', '2025-07-25'),
(3, 'Kiran Rathi',     3, 'Average sound quality', 'Headphones', '2025-07-10'),
(4, 'Ananya Nair',     4, 'Slow UI on the new update', 'Tablet', '2025-06-15'),
(5, 'Vikram Sharma',   2, NULL, 'Smartwatch', '2025-07-30'),
(6, 'Neha Desai',      5, 'Very fast and smooth', 'Smartphone', '2025-07-28'),
(7, 'Sanjay Pillai',   4, NULL, 'Laptop', '2025-07-01'),
(8, 'Divya Iyer',      1, 'Hangs often and very slow', 'Smartphone', '2025-07-05'),
(9, 'Manoj Kumar',     5, 'Amazing features and performance', 'Smartphone', '2025-07-31'),
(10, 'Sneha Rao',      3, 'Not bad, but camera is slow', 'Smartphone', '2025-07-18');

-- Step 5: Retrieve feedback with rating >= 4 for product "Smartphone"
SELECT customer_name, rating, comment
FROM feedback
WHERE rating >= 4 AND product = 'Smartphone';
-- Step 6: Use LIKE to find comments with the word "slow"
SELECT *
FROM feedback
WHERE comment LIKE '%slow%';
-- Step 7: Use BETWEEN for dates within the last 30 days (assuming today is 2025-08-01)
SELECT *
FROM feedback
WHERE submitted_date BETWEEN '2025-07-02' AND '2025-08-01';

-- Step 8: Identify NULL comments
SELECT *
FROM feedback
WHERE comment IS NULL;

-- Step 9: Use DISTINCT to list reviewed products
SELECT DISTINCT product
FROM feedback;

-- Step 10: Sort by rating DESC, then submitted_date DESC
SELECT *
FROM feedback
ORDER BY rating DESC, submitted_date DESC;