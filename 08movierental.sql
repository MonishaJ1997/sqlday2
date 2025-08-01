CREATE DATABASE movie_rental_db;
USE movie_rental_db;
-- Step 3: Create the movies table
CREATE TABLE movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(150),
    genre VARCHAR(50),
    price DECIMAL(6,2),
    rating DECIMAL(3,1),
    available BOOLEAN
);
-- Step 4: Insert sample data
INSERT INTO movies VALUES
(1, 'Star Wars: A New Hope',     'Action',     120.00, 8.6, TRUE),
(2, 'Mission Impossible',        'Thriller',   150.00, 7.8, TRUE),
(3, 'The Godfather',             'Crime',      130.00, 9.2, TRUE),
(4, 'Star Trek Beyond',          'Sci-Fi',     110.00, 7.1, FALSE),
(5, 'Inception',                 'Thriller',   160.00, 8.8, TRUE),
(6, 'The Notebook',              'Romance',    100.00, 7.9, FALSE),
(7, 'Star Dust',                 'Fantasy',    90.00,  NULL, TRUE),
(8, 'Mad Max: Fury Road',        'Action',     140.00, 8.1, TRUE),
(9, 'Joker',                     'Drama',      125.00, 8.4, TRUE),
(10, 'Star Wars: The Last Jedi', 'Action',     150.00, 7.0, FALSE);

-- Step 5: List all available action or thriller movies
SELECT title, genre, rating
FROM movies
WHERE available = TRUE AND genre IN ('Action', 'Thriller');

-- Step 6: Find movies with "Star" in the title
SELECT *
FROM movies
WHERE title LIKE '%Star%';

-- Step 7: Use IN for genre filtering (example: Action, Drama, Sci-Fi)
SELECT *
FROM movies
WHERE genre IN ('Action', 'Drama', 'Sci-Fi');
-- Step 8: Identify movies with NULL ratings
SELECT *
FROM movies
WHERE rating IS NULL;
-- Step 9: List all DISTINCT genres
SELECT DISTINCT genre
FROM movies;
-- Step 10: Sort by rating DESC, then price ASC
SELECT *
FROM movies
ORDER BY rating DESC, price ASC;