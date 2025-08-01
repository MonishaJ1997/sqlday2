CREATE DATABASE loan_tracker_db;
-- Step 2: Use the database
USE loan_tracker_db;

-- Step 3: Create the loans table
CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    applicant_name VARCHAR(100),
    amount DECIMAL(10,2),
    loan_type VARCHAR(50),
    status VARCHAR(20),
    approval_date DATE
);
-- Step 4: Insert sample data
INSERT INTO loans VALUES
(1, 'Ravi Kumar',     45000.00,  'Personal',  'Pending',     NULL),
(2, 'Anita Sharma',   150000.00, 'Home',      'Approved',    '2025-07-15'),
(3, 'Suresh Nair',    200000.00, 'Education', 'Approved',    '2025-07-20'),
(4, 'Kiran Raj',      250000.00, 'Business',  'Rejected',    '2025-07-18'),
(5, 'Meena Iyer',     80000.00,  'Home',      'Pending',     NULL),
(6, 'Tarun Joseph',   300000.00, 'Car',       'Approved',    '2025-07-25'),
(7, 'Gayathri Devi',  180000.00, 'Education', 'Pending',     NULL),
(8, 'Amit Patel',      60000.00, 'Personal',  'Approved',    '2025-07-10'),
(9, 'Pooja Ramesh',   500000.00, 'Home',      'Approved',    '2025-07-28'),
(10,'Sathish Kumar',   55000.00, 'Education', 'Pending',     NULL);
-- Step 5: Filter loans where amount BETWEEN ₹50,000 and ₹200,000
SELECT *
FROM loans
WHERE amount BETWEEN 50000 AND 200000;
-- Step 6: Use IN for loan types (Home, Education)
SELECT *
FROM loans
WHERE loan_type IN ('Home', 'Education');
-- Step 7: Check NULL for approval_date
SELECT *
FROM loans
WHERE approval_date IS NULL;
-- Step 8: Show applicant_name, amount, and status
SELECT applicant_name, amount, status
FROM loans;
SELECT *
FROM loans
ORDER BY amount DESC;