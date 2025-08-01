CREATE DATABASE pet_adoption_db;
USE pet_adoption_db;
-- Step 3: Create the pets table
CREATE TABLE pets (
    pet_id INT PRIMARY KEY,
    name VARCHAR(100),
    species VARCHAR(50),
    breed VARCHAR(100),
    age INT,
    adopted BOOLEAN,
    owner_name VARCHAR(100)
);
-- Step 4: Insert sample data
INSERT INTO pets VALUES
(1, 'Buddy',     'Dog',   'German Shepherd',     3, FALSE, NULL),
(2, 'Mittens',   'Cat',   'Persian',              2, TRUE,  'Ravi'),
(3, 'Rex',       'Dog',   'Labrador',             5, TRUE,  'Anita'),
(4, 'Bella',     'Dog',   'Australian Shepherd',  4, FALSE, NULL),
(5, 'Charlie',   'Rabbit','Dutch',                1, FALSE, NULL),
(6, 'Luna',      'Cat',   'Siamese',              6, TRUE,  'Manoj'),
(7, 'Shadow',    'Dog',   'Belgian Shepherd',     2, FALSE, NULL),
(8, 'Daisy',     'Rabbit','Angora',               3, TRUE,  'Meera'),
(9, 'Leo',       'Dog',   'Golden Retriever',     4, TRUE,  'Kiran'),
(10,'Simba',     'Cat',   'Maine Coon',           1, FALSE, NULL);
-- Step 4: Insert sample data
-- Step 5: Retrieve pets not yet adopted
SELECT *
FROM pets
WHERE adopted = FALSE;
SELECT *
FROM pets
WHERE age BETWEEN 1 AND 5;
SELECT *
FROM pets
WHERE breed LIKE '%shepherd%';
-- Step 8: Show name, breed, and species
SELECT name, breed, species
FROM pets;
SELECT *
FROM pets
WHERE owner_name IS NULL;
-- Step 10: Use DISTINCT for species
SELECT DISTINCT species
FROM pets;
-- Step 11: Sort by age ASC, name ASC
SELECT *
FROM pets
ORDER BY age ASC, name ASC;