CREATE DATABASE wallet_db;
USE wallet_db;

-- Step 3: Create the transactions table
CREATE TABLE transactions (
    txn_id INT PRIMARY KEY,
    user_id INT,
    amount DECIMAL(10,2),
    txn_type VARCHAR(50),
    txn_date DATE,
    status VARCHAR(20)
);
INSERT INTO transactions VALUES
(1, 101, 250.00, 'mobile_recharge',   '2025-07-01', 'Success'),
(2, 102, 1200.00, 'bill_payment',      '2025-07-02', 'Failed'),
(3, 103, 500.00,  'wallet_recharge',   '2025-07-03', 'Success'),
(4, 104, 1500.00, 'shopping',          '2025-07-04', NULL),
(5, 105, 800.00,  'recharge_offer',    '2025-07-05', 'Pending'),
(6, 106, 75.00,   'movie_ticket',      '2025-07-06', 'Success'),
(7, 107, 999.00,  'mobile_recharge',   '2025-07-07', NULL),
(8, 108, 300.00,  'wallet_recharge',   '2025-07-08', 'Success'),
(9, 109, 150.00,  'recharge_bonus',    '2025-07-09', 'Success'),
(10, 110, 2000.00,'hotel_booking',     '2025-07-10', 'Failed');
-- Step 5: Filter transactions between ₹100 and ₹1000
SELECT user_id, amount, txn_type
FROM transactions
WHERE amount BETWEEN 100 AND 1000;
-- Step 6: Use LIKE to find txn_type containing “recharge”
SELECT *
FROM transactions
WHERE txn_type LIKE '%recharge%';

-- Step 7: Identify NULL statuses
SELECT *
FROM transactions
WHERE status IS NULL;
-- Step 8: Sort by txn_date DESC
SELECT *
FROM transactions
ORDER BY txn_date DESC;