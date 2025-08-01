CREATE DATABASE music_db;
-- Step 2: Use the database
USE music_db;
-- Step 3: Create the albums table
CREATE TABLE albums (
    album_id INT PRIMARY KEY,
    artist VARCHAR(100),
    genre VARCHAR(50),
    title VARCHAR(150),
    release_year INT,
    price DECIMAL(6,2)
);
-- Step 4: Insert sample data
INSERT INTO albums VALUES
(1, 'John Coltrane',     'Jazz',       'A Love Supreme',        2016, 699.00),
(2, 'Ludovico Einaudi',  'Classical',  'Elements',              2018, 799.00),
(3, 'Taylor Swift',      'Pop',        'Lover',                 2019, 899.00),
(4, 'Miles Davis',       'Jazz',       'Kind of Blue',          2020, 999.00),
(5, 'Yo-Yo Ma',          'Classical',  'Simply Baroque',        2014, 849.00),
(6, 'Adele',             'Pop',        '21',                    2011, 649.00),
(7, 'The Beatles',       'Rock',       'Love Songs',            2015, NULL),
(8, 'Norah Jones',       'Jazz',       'Come Away with Me',     2017, 750.00),
(9, 'Yanni',             'Classical',  'Love Lights the World', 2021, NULL),
(10, 'Coldplay',         'Alternative','A Head Full of Dreams', 2016, 899.00);
-- Step 5: Show albums in the genre 'Jazz' or 'Classical' released after 2015
SELECT title, artist, price
FROM albums
WHERE genre IN ('Jazz', 'Classical') AND release_year > 2015;
-- Step 6: Use DISTINCT to list all artists
SELECT DISTINCT artist
FROM albums;
-- Step 7: Use LIKE for album titles containing “Love”
SELECT *
FROM albums
WHERE title LIKE '%Love%';
-- Step 8: Handle albums with NULL price
SELECT *
FROM albums
WHERE price IS NULL;
-- Step 9: Sort by release_year DESC, then title ASC
SELECT *
FROM albums
ORDER BY release_year DESC, title ASC;