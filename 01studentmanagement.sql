CREATE DATABASE student_db;
USE student_db;
-- Step 3: Create the students table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    grade DECIMAL(5,2),
    attendance DECIMAL(5,2),
    subject VARCHAR(50),
    email VARCHAR(100)
);
INSERT INTO students VALUES
(1, 'Alice Johnson',     85.5, 92.0, 'Math',     'alice@example.com'),
(2, 'Bob Smith',         78.0, 88.5, 'Science',  'bob@example.com'),
(3, 'Angela Carter',     91.0, 95.0, 'History',  NULL),
(4, 'David Lee',         83.5, 89.0, 'Math',     'david@example.com'),
(5, 'Andrew Martinez',   88.0, 91.0, 'Science',  'andrew@example.com'),
(6, 'Catherine Blake',   72.0, 93.0, 'English',  NULL),
(7, 'Aaron Paul',        95.0, 98.0, 'Math',     'aaron@example.com'),
(8, 'Emma Watson',       82.0, 90.5, 'Science',  'emma@example.com'),
(9, 'Chris Evans',       60.0, 80.0, 'Math',     'chris@example.com'),
(10, 'Amelia Stone',     89.5, 94.0, 'Biology',  'amelia@example.com');
SELECT name, grade
FROM students
WHERE grade > 80 AND attendance > 90;
SELECT DISTINCT subject
FROM students;
SELECT *
FROM students
WHERE name LIKE 'A%';
-- Step 8: Select students in Math or Science
SELECT *
FROM students
WHERE subject IN ('Math', 'Science');
-- Step 9: Find students with NULL email addresses
SELECT *
FROM students
WHERE email IS NULL;
SELECT *
FROM students
ORDER BY grade DESC, name ASC;