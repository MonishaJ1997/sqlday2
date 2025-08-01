-- Step 1: Create the database
CREATE DATABASE employee_db;
USE employee_db;


-- Step 3: Create the employees table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    email VARCHAR(100),
    hire_date DATE,
    manager_id INT
);
-- Step 4: Insert sample data
INSERT INTO employees VALUES
(1, 'John Smith',     'Sales',      60000, 'john.smith@example.com',     '2020-01-15', NULL),
(2, 'Emily Rose',     'Marketing',  72000, 'emily.rose@example.com',     '2019-03-10', 1),
(3, 'Michael Jordan', 'Sales',      48000, 'mjordan@example.com',        '2021-06-01', 1),
(4, 'Sarah Logan',    'HR',         51000, 'sarah.logan@example.com',    '2022-02-20', 5),
(5, 'Raj Veeran',     'Finance',    85000, 'raj.veeran@example.com',     '2018-11-25', NULL),
(6, 'Kiran Suman',    'Marketing',  55000, 'kiran.suman@example.com',    '2020-09-12', 2),
(7, 'Brian Nolan',    'IT',         47000, 'brian.nolan@example.com',    '2023-01-05', 9),
(8, 'Anna Sebastian', 'Sales',      65000, 'anna.sebastian@example.com', '2019-07-19', 1),
(9, 'Karen Raman',    'IT',         42000, 'karen.raman@example.com',    '2021-05-30', 5),
(10, 'Steven Khan',   'Marketing',  39000, 'steven.khan@example.com',    '2023-03-22', 2);

-- Step 5: Select employees with salary > 50,000 in Sales or Marketing
SELECT name, salary, department
FROM employees
WHERE salary > 50000 AND department IN ('Sales', 'Marketing');

-- Step 6: List all unique departments
SELECT DISTINCT department
FROM employees;

-- Step 7: Find employees whose name ends with 'an'
SELECT *
FROM employees
WHERE name LIKE '%an';

-- Step 8: Identify employees with no manager (manager_id IS NULL)
SELECT *
FROM employees
WHERE manager_id IS NULL;

-- Step 9: Use BETWEEN for salaries between 40,000 and 80,000
SELECT *
FROM employees
WHERE salary BETWEEN 40000 AND 80000;


-- Step 10: Sort by department ASC, then salary DESC
SELECT *
FROM employees
ORDER BY department ASC, salary DESC;
