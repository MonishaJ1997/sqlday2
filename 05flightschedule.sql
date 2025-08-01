-- Step 1: Create the database
CREATE DATABASE flight_db;
-- Step 2: Use the database
USE flight_db;

-- Step 3: Create the flights table
CREATE TABLE flights (
    flight_id INT PRIMARY KEY,
    flight_number VARCHAR(20),
    origin VARCHAR(100),
    destination VARCHAR(100),
    status VARCHAR(50),
    departure_time DATETIME
);

-- Step 4: Insert sample data
INSERT INTO flights VALUES
(1, '6E101',  'Delhi',     'Chennai',   'On Time',    '2025-08-01 09:00:00'),
(2, 'AI302',  'Mumbai',    'Delhi',     'Delayed',    '2025-08-01 10:30:00'),
(3, '6E202',  'Kolkata',   'Chennai',   'On Time',    '2025-08-01 15:00:00'),
(4, 'SG450',  'Delhi',     'Bangalore', NULL,         '2025-08-01 12:45:00'),
(5, 'AI777',  'Hyderabad', 'Mumbai',    'Cancelled',  '2025-08-01 18:00:00'),
(6, 'UK999',  'Pune',      'Ahmedabad', 'On Time',    '2025-08-01 08:00:00'),
(7, 'IX121',  'Delhi',     'Goa',       NULL,         '2025-08-01 20:00:00'),
(8, 'EMAI',   'Dubai',     'Chennai',   'On Time',    '2025-08-01 23:00:00'),
(9, 'SMAI',   'Singapore', 'Mumbai',    'On Time',    '2025-08-01 06:30:00'),
(10, '6E301', 'Delhi',     'Kolkata',   'On Time',    '2025-08-01 13:15:00');
-- Step 5: Find flights going to ‘Chennai’ or ‘Mumbai’
SELECT flight_number, origin, destination
FROM flights
WHERE destination IN ('Chennai', 'Mumbai');
-- Step 6: Find flights where flight_number ends with 'AI'
SELECT *
FROM flights
WHERE flight_number LIKE '%AI';

-- Step 7: Use BETWEEN for departure times within the day (e.g., 08:00 to 18:00)
SELECT *
FROM flights
WHERE departure_time BETWEEN '2025-08-01 08:00:00' AND '2025-08-01 18:00:00';
-- Step 8: Find flights with NULL status
SELECT *
FROM flights
WHERE status IS NULL;

-- Step 9: List all unique destinations
SELECT DISTINCT destination
FROM flights;
-- Step 10: Sort all flights by departure_time ASC
SELECT *
FROM flights
ORDER BY departure_time ASC;