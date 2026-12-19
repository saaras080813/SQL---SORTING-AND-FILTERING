CREATE TABLE IF NOT EXISTS book (

book_id INTEGER PRIMARY KEY,

title TEXT NOT NULL,

genre TEXT NOT NULL,

rating REAL NOT NULL,

pages INTEGER NOT NULL,

pub_year INTEGER NOT NULL

);

INSERT INTO book VALUES (1, 'Dragon Quest', 'Fantasy', 9.2, 312, 2021);

INSERT INTO book VALUES (2, 'Code Wizards', 'Sci-Fi', 8.5, 280, 2020);

INSERT INTO book VALUES (3, 'Ocean Deep', 'Adventure', 7.8, 195, 2022);

INSERT INTO book VALUES (4, 'Star Rangers', 'Sci-Fi', 9.5, 340, 2019);

INSERT INTO book VALUES (5, 'Forest Secrets', 'Fantasy', 8.1, 228, 2023);

INSERT INTO book VALUES (6, 'Robot City', 'Sci-Fi', 7.2, 260, 2021);

INSERT INTO book VALUES (7, 'Time Jumpers', 'Adventure', 8.9, 175, 2022);

INSERT INTO book VALUES (8, 'Magic Academy', 'Fantasy', 9.0, 398, 2020);

SELECT * FROM book;

-- PART 2: ORDER by --

-- sort all books lowest rating first ( ASC is the default)
SELECT title, rating FROM book ORDER BY rating ASC;

-- Sort all books highest rating first
SELECT title, rating FROM book ORDER BY rating DESC;

-- SORT by genre A-Z, then highest rating first within each game
SELECT title, genre, rating FROM book ORDER BY genre ASC, rating DESC;

--- PART 3: LIMIT
-- TOP 3 HIGHEST RATED BOOKS
select title, rating FROM book ORDER BY rating DECS LIMIT 3;

-- 5 oldest books by publication year
SELECT title, pub_year FROM book ORDER BY pub_year ASC LIMIT 5;

-- PART 4: GROUP BY --
-- how many books are in each gmae?
SELECT genre, COUNT(*) AS book_count FROM book GROUP BY genre;

-- Total pages and average rating per genre
SELECT genre, SUM(pages) AS total_pages, AVG(rating) AS avg_rating FROM book GROUP BY genre;

-- PART 5: HAVING 
--GENRES that have more then 2 books
SELECT genre, COUNT(*) AS book_count FROM book GROUP BY genre HAVING COUNT(*) > 2;

-- genres wehre the average rating is al least 8.5
SELECT genre, AVG(rating) AS avg_rating FROM book GROUP BY genre HAVING AVG(rating) >= 8.5;