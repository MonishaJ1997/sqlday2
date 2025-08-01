CREATE DATABASE bookstore_db;
USE bookstore_db;

-- Step 3: Create the books table
CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(200),
    author VARCHAR(100),
    genre VARCHAR(50),
    price DECIMAL(10,2),
    published_year INT,
    stock INT
);

-- Step 4: Insert sample data
INSERT INTO books VALUES
(1, 'The Silent Patient',     'Alex Michaelides', 'Fiction',     450.00, 2019, 12),
(2, 'Atomic Habits',          'James Clear',       'Self-Help',   550.00, 2018, 7),
(3, 'The Alchemist',          'Paulo Coelho',      'Fiction',     399.00, 2010, 10),
(4, 'Educated',               'Tara Westover',     'Memoir',      620.00, 2018, NULL),
(5, 'The Great Gatsby',       'F. Scott Fitzgerald','Fiction',    300.00, 1925, 5),
(6, 'Sapiens',                'Yuval Noah Harari', 'Non-Fiction', 800.00, 2014, 3),
(7, 'The Psychology of Money','Morgan Housel',     'Finance',     499.00, 2020, 0),
(8, 'To Kill a Mockingbird',  'Harper Lee',        'Fiction',     350.00, 1960, 8),
(9, 'The Power of Now',       'Eckhart Tolle',     'Spiritual',   460.00, 2004, 6),
(10, 'The Midnight Library',  'Matt Haig',         'Fiction',     475.00, 2021, NULL);

-- Step 5: Get all fiction books priced under 500
SELECT title, author, price
FROM books
WHERE genre = 'Fiction' AND price < 500;
-- Step 6: List all DISTINCT genres
SELECT DISTINCT genre
FROM books;
-- Step 7: Find books with titles starting with 'The'
SELECT *
FROM books
WHERE title LIKE 'The%';
-- Step 8: Filter books published between 2010 and 2023
SELECT *
FROM books
WHERE published_year BETWEEN 2010 AND 2023;
-- Step 9: Identify books with NULL stock values
SELECT *
FROM books
WHERE stock IS NULL;

-- Step 10: Sort books by published_year DESC, then title ASC
SELECT *
FROM books
ORDER BY published_year DESC, title ASC;