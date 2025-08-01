CREATE DATABASE vehicle_service_db;
USE vehicle_service_db;
-- Step 3: Create the services table
CREATE TABLE services (
    service_id INT PRIMARY KEY,
    vehicle_no VARCHAR(20),
    service_type VARCHAR(50),
    cost DECIMAL(8,2),
    service_date DATE,
    technician VARCHAR(100)
);

-- Step 4: Insert sample data
INSERT INTO services VALUES
(1, 'TN01AB1234', 'Oil Change',      750.00,  '2025-07-30', 'Ravi Kumar'),
(2, 'TN02BC5678', 'Engine Repair',   3200.00, '2025-06-28', 'Ajay Mehta'),
(3, 'KA03XY9999', 'Brake Service',   1500.00, '2025-07-20', 'Priya Desai'),
(4, 'MH04DE1009', 'Tire Replacement',600.00,  '2025-07-10', NULL),
(5, 'DL05FG4321', 'Battery Check',   400.00,  '2025-07-01', 'Sunil Rao'),
(6, 'TN01AB1239', 'General Service', 999.00,  '2025-07-18', 'Ravi Kumar'),
(7, 'TN99ZZ9999', 'Oil Change',      850.00,  '2025-07-25', NULL),
(8, 'KL08HJ5432', 'Wheel Alignment', 1200.00, '2025-07-22', 'Anita Sinha'),
(9, 'AP09QW8899', 'Coolant Check',   500.00,  '2025-07-15', 'Vikram Solanki'),
(10, 'TN07HG7777', 'Transmission',   4500.00, '2025-06-15', 'Rahul Sharma');
-- Assuming today is '2025-08-01'
SELECT vehicle_no, service_type, cost
FROM services
WHERE service_date BETWEEN '2025-07-02' AND '2025-08-01';
-- Step 6: Use LIKE to find vehicles ending with “9”
SELECT *
FROM services
WHERE vehicle_no LIKE '%9';

-- Step 7: Filter services with cost BETWEEN 500 and 2000
SELECT *
FROM services
WHERE cost BETWEEN 500 AND 2000;
-- Step 8: Identify records with NULL technician
SELECT *
FROM services
WHERE technician IS NULL;

-- Step 9: Use DISTINCT to list service types
SELECT DISTINCT service_type
FROM services;
-- Step 10: Sort by service_date DESC, then cost ASC
SELECT *
FROM services
ORDER BY service_date DESC, cost ASC;