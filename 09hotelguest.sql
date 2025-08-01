CREATE DATABASE hotels_db;
USE hotels_db;
-- Step 3: Create the guests table
CREATE TABLE guests (
    guest_id INT PRIMARY KEY,
    name VARCHAR(100),
    room_type VARCHAR(50),
    check_in DATE,
    check_out DATE,
    payment_status VARCHAR(20)
);

-- Step 4: Insert sample data
INSERT INTO guests VALUES
(1, 'Karthik Reddy',     'Deluxe',     '2025-07-20', '2025-07-24', 'Paid'),
(2, 'Asha Mehta',        'Standard',   '2025-07-22', '2025-07-23', 'Unpaid'),
(3, 'Kiran Suresh',      'Suite',      '2025-07-18', '2025-07-22', NULL),
(4, 'Ravi Kumar',        'Deluxe',     '2025-07-15', '2025-07-18', 'Paid'),
(5, 'Kavitha Nair',      'Suite',      '2025-07-25', '2025-07-28', 'Paid'),
(6, 'Nikhil Joshi',      'Standard',   '2025-07-10', '2025-07-12', NULL),
(7, 'Keerthana Babu',    'Standard',   '2025-07-23', '2025-07-26', 'Paid'),
(8, 'John Abraham',      'Deluxe',     '2025-07-01', '2025-07-04', 'Paid'),
(9, 'Kamala Devi',       'Suite',      '2025-07-27', '2025-07-30', NULL),
(10, 'Rohan Murthy',     'Standard',   '2025-07-24', '2025-07-25', 'Unpaid');
SELECT name, room_type, check_in
FROM guests
WHERE check_in BETWEEN '2025-07-20' AND '2025-07-26';
-- Step 6: Filter guests with NULL payment_status
SELECT *
FROM guests
WHERE payment_status IS NULL;
-- Step 7: Find guests with names starting with “K”
SELECT *
FROM guests
WHERE name LIKE 'K%';

-- Step 8: List DISTINCT room types
SELECT DISTINCT room_type
FROM guests;
-- Step 9: Sort by check_out DESC, then name ASC
SELECT *
FROM guests
ORDER BY check_out DESC, name ASC;