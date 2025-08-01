CREATE DATABASE clinic_db;
USE clinic_db;


-- Step 3: Create the appointments table
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    doctor_name VARCHAR(100),
    date DATE,
    status VARCHAR(20),
    notes TEXT
);
INSERT INTO appointments VALUES
(1, 'Ramesh Kumar',   'Dr. Meena',    '2025-07-28', 'Completed', 'Routine checkup'),
(2, 'Geetha Sharma',  'Dr. Meena',    '2025-07-29', 'Pending',   NULL),
(3, 'Sathish Kumar',  'Dr. Ravi',     '2025-07-30', 'Completed', 'Back pain'),
(4, 'Vinoth Raj',     'Dr. Aruna',    '2025-07-31', 'Cancelled', NULL),
(5, 'John Matthew',   'Dr. Meena',    '2025-08-01', 'Pending',   'Headache'),
(6, 'Smith Thomas',   'Dr. Ravi',     '2025-08-02', 'Completed', NULL),
(7, 'Anitha George',  'Dr. Aruna',    '2025-08-03', 'Pending',   'Consultation'),
(8, 'Muthuvel',       'Dr. Meena',    '2025-08-04', 'Completed', 'Diabetes review'),
(9, 'Krishna N',      'Dr. Ravi',     '2025-08-05', 'Cancelled', NULL),
(10,'Sneha Nathan',   'Dr. Aruna',    '2025-08-06', 'Completed', 'Fever & Cold');
-- Step 5: Filter appointments within a given week (e.g., 2025-07-29 to 2025-08-04)
SELECT *
FROM appointments
WHERE date BETWEEN '2025-07-29' AND '2025-08-04';
SELECT *
FROM appointments
WHERE patient_name LIKE '%th%';
-- Step 7: Show doctor_name, date, and status
SELECT doctor_name, date, status
FROM appointments;
-- Step 8: NULL check for notes
SELECT *
FROM appointments
WHERE notes IS NULL;

-- Step 9: DISTINCT doctors list
SELECT DISTINCT doctor_name
FROM appointments;
-- Step 10: Sort by date DESC
SELECT *
FROM appointments
ORDER BY date DESC;