CREATE DATABASE bus_routes_db;
USE bus_routes_db;

-- Step 3: Create the routes table
CREATE TABLE routes (
    route_id INT PRIMARY KEY,
    bus_no VARCHAR(20),
    origin VARCHAR(100),
    destination VARCHAR(100),
    departure TIME,
    arrival TIME,
    status VARCHAR(20)
);
-- Step 4: Insert sample data
INSERT INTO routes VALUES
(1, 'TN45AB1234', 'Coimbatore', 'Madurai',     '06:30:00', '10:00:00', 'On Time'),
(2, 'TN67XY5678', 'Coimbatore', 'Chennai',     '07:00:00', '13:30:00', 'Delayed'),
(3, 'KL08CC9012', 'Kochi',      'Thiruvananthapuram', '09:00:00', '12:00:00', NULL),
(4, 'TN90MN5555', 'Madurai',    'Tirunelveli', '10:30:00', '13:30:00', 'Cancelled'),
(5, 'KA01AB9999', 'Bangalore',  'Coimbatore',  '05:15:00', '09:00:00', NULL),
(6, 'TN45GH3210', 'Coimbatore', 'Madurai',     '08:00:00', '11:45:00', 'On Time'),
(7, 'TN33LM4455', 'Chennai',    'Kumbakonam',  '11:00:00', '15:00:00', 'On Time'),
(8, 'TN59HH2233', 'Erode',      'Nagapattinam','12:00:00', '17:30:00', NULL),
(9, 'TN07JK1001', 'Salem',      'Madurai',     '06:45:00', '10:45:00', 'On Time'),
(10,'PY11KL7890', 'Puducherry', 'Villupuram',  '13:00:00', '14:30:00', 'On Time');
-- Step 5: Select buses that go from "Coimbatore" to "Madurai"
SELECT bus_no, departure, arrival
FROM routes
WHERE origin = 'Coimbatore' AND destination = 'Madurai';

-- Step 6: Use LIKE to match destinations ending in “pur”
SELECT *
FROM routes
WHERE destination LIKE '%pur';

-- Step 7: Use IN for multiple cities (e.g., Madurai, Chennai, Salem)
SELECT *
FROM routes
WHERE origin IN ('Madurai', 'Chennai', 'Salem');

-- Step 8: Find routes where status IS NULL
SELECT *
FROM routes
WHERE status IS NULL;
-- Step 9: Sort by departure ASC
SELECT *
FROM routes
ORDER BY departure ASC;