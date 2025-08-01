CREATE DATABASE school_db;
USE school_db;

-- Step 3: Create the subject_enrollments table
CREATE TABLE subject_enrollments (
    enroll_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    subject VARCHAR(50),
    grade INT,
    status VARCHAR(20)
);
-- Step 4: Insert sample data
INSERT INTO subject_enrollments VALUES
(1, 'Aarthi Kumari',   'Math',     85, 'Active'),
(2, 'Ravi Kumar',      'English',  90, 'Active'),
(3, 'Sneha Thomas',    'Science',  78, 'Completed'),
(4, 'Kiran Raj',       'Math',     60, NULL),
(5, 'Rekha Iyer',      'English',  82, 'Completed'),
(6, 'Sathish Kumar',   'History',  74, NULL),
(7, 'Rahul Sharma',    'Math',     88, 'Active'),
(8, 'Meena George',    'English',  55, NULL),
(9, 'Ramesh R',        'Science',  92, 'Active'),
(10,'Kavitha Devi',    'Math',     80, 'Completed');
-- Step 5: Filter students with grades >= 80 in Math or English
SELECT *
FROM subject_enrollments
WHERE grade >= 80 AND subject IN ('Math', 'English');
SELECT *
FROM subject_enrollments
WHERE student_name LIKE '%th%';
-- Step 7: NULL check for status
SELECT *
FROM subject_enrollments
WHERE status IS NULL;
-- Step 8: Use DISTINCT to list all subjects
SELECT DISTINCT subject
FROM subject_enrollments;

SELECT *
FROM subject_enrollments
ORDER BY grade DESC;