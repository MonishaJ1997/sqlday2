CREATE DATABASE gym_db;
USE gym_db;
-- Step 5: Retrieve active members aged between 20 and 40
-- Step 3: Create the members table
CREATE TABLE memberss (
    member_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    plan_type VARCHAR(50),
    start_date DATE,
    status VARCHAR(20)
);
INSERT INTO memberss VALUES
(1, 'Sundar Raj',     25, 'Gold',      '2025-07-01', 'Active'),
(2, 'Priya Sharma',   32, 'Silver',    '2025-06-15', 'Active'),
(3, 'Sanjay Kumar',   22, 'Platinum',  '2025-07-10', NULL),
(4, 'Meena Devi',     45, 'Gold',      '2024-12-01', 'Inactive'),
(5, 'Ravi Teja',      29, 'Silver',    '2025-05-05', 'Active'),
(6, 'Sneha Nair',     34, 'Platinum',  '2025-06-20', 'Active'),
(7, 'Amit Verma',     19, 'Gold',      '2025-07-25', 'Active'),
(8, 'Sara Ali',       39, 'Diamond',   '2025-04-01', NULL),
(9, 'Suresh Raina',   27, 'Gold',      '2025-03-01', 'Active'),
(10, 'Kiran Kumar',   41, 'Silver',    '2025-02-01', 'Active');

-- Step 5: Retrieve active members aged between 20 and 40
SELECT name, age, plan_type
FROM memberss
WHERE status = 'Active' AND age BETWEEN 20 AND 40;
-- Step 6: Use DISTINCT to list all plan types
SELECT DISTINCT plan_type
FROM memberss;

SELECT *
FROM memberss
WHERE name LIKE 'S%';


SELECT *
FROM memberss
WHERE status IS NULL;
-- Step 9: Sort by age ASC, then name ASC
SELECT *
FROM memberss
ORDER BY age ASC, name ASC;
