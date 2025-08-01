CREATE DATABASE course_db;
-- Step 2: Use the database
USE course_db;

-- Step 3: Create the courses table
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(150),
    category VARCHAR(50),
    duration INT,  -- in hours
    price DECIMAL(10,2),
    instructor VARCHAR(100),
    status VARCHAR(20)
    );
    
-- Step 4: Insert sample data
INSERT INTO courses VALUES
(1, 'Data Science Basics',     'Tech',      40,  899.00, 'Dr. Anil Kumar',     'Active'),
(2, 'Marketing 101',           'Business',  30,  1100.00, 'Priya Mehta',        'Inactive'),
(3, 'Data Structures in C++',  'Tech',      35,  950.00, 'Rahul Sharma',       'Active'),
(4, 'Business Analytics',      'Business',  25,  999.00, NULL,                 'Active'),
(5, 'Graphic Design Mastery',  'Design',    20,  1200.00, 'Neha Singh',         'Active'),
(6, 'Data Engineering Pro',    'Tech',      50,  999.00, 'Dr. Anil Kumar',     'Active'),
(7, 'Startup Strategy',        'Business',  18,  850.00, 'Ravi Kiran',         'Active'),
(8, 'Intro to Python',         'Tech',      28,  700.00, NULL,                 'Inactive'),
(9, 'Finance for Beginners',   'Finance',   22,  650.00, 'Nidhi Jain',         'Active'),
(10, 'Digital Marketing',      'Business',  32,  950.00, 'Priya Mehta',        'Active');

-- Step 5: Get courses that are active and under ₹1000
SELECT title, category, price
FROM courses
WHERE status = 'Active' AND price < 1000;

-- Step 6: List all DISTINCT instructors
SELECT DISTINCT instructor
FROM courses;
-- Step 7: Find courses starting with "Data"
SELECT *
FROM courses
WHERE title LIKE 'Data%';

-- Step 8: Filter courses by category IN (‘Tech’, ‘Business’)
SELECT *
FROM courses
WHERE category IN ('Tech', 'Business');

-- Step 10: Sort by price DESC, duration ASC
SELECT *
FROM courses
ORDER BY price DESC, duration ASC;