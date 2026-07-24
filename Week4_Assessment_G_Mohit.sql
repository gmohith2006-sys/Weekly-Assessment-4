-- ============================================================
-- bookmart_setup.sql
-- Fresh dataset for Week 4 Weekly Assessment
-- The Unlox Academy · DA/DS Track
-- ============================================================
-- Three related tables — designed to exercise every Week 4 concept:
--   authors : self-join via mentor_id
--   books   : joined to authors via author_id
--   sales   : joined to books via book_id
--
-- HOW TO RUN:
--   1. Open MySQL Workbench
--   2. File > Open SQL Script > select this file
--   3. Press Ctrl+Shift+Enter
--   4. Verify:
--        SELECT COUNT(*) FROM bookmart.authors;   -- 10
--        SELECT COUNT(*) FROM bookmart.books;     -- 25
--        SELECT COUNT(*) FROM bookmart.sales;     -- 40
-- ============================================================

DROP DATABASE IF EXISTS bookmart;
CREATE DATABASE bookmart;
USE bookmart;

-- ============================================================
-- authors — 10 rows, 3 mentor relationships for SELF JOIN
-- ============================================================
CREATE TABLE authors (
    author_id    INT PRIMARY KEY,
    name         VARCHAR(60),
    country      VARCHAR(30),
    born_year    INT,
    mentor_id    INT,       -- self-reference for SELF JOIN
    FOREIGN KEY (mentor_id) REFERENCES authors(author_id)
);

INSERT INTO authors VALUES
    (1,  'Chetan Bhagat',        'India',   1974, NULL),
    (2,  'Amish Tripathi',       'India',   1974, NULL),
    (3,  'Ruskin Bond',          'India',   1934, NULL),
    (4,  'Preeti Shenoy',        'India',   1971, 1),     -- mentored by Chetan
    (5,  'Devdutt Pattanaik',    'India',   1970, NULL),
    (6,  'James Clear',          'USA',     1986, NULL),
    (7,  'Yuval Harari',         'Israel',  1976, NULL),
    (8,  'Alex Michaelides',     'UK',      1977, 7),     -- mentored by Yuval
    (9,  'Robert Kiyosaki',      'USA',     1947, NULL),
    (10, 'Malcolm Gladwell',     'Canada',  1963, 7);     -- mentored by Yuval

-- ============================================================
-- books — 25 rows, spanning 7 genres and 10 authors
-- Author 3 (Ruskin Bond) and Author 9 (Kiyosaki) have some intentional
-- design decisions for LEFT JOIN demos below
-- ============================================================
CREATE TABLE books (
    book_id          INT PRIMARY KEY,
    title            VARCHAR(80),
    author_id        INT,
    genre            VARCHAR(30),
    price            DECIMAL(6, 2),
    published_year   INT,
    avg_rating       DECIMAL(3, 2),
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

INSERT INTO books VALUES
    -- Chetan Bhagat (author 1) — Fiction
    (101, 'Half Girlfriend',              1, 'Fiction',   199.00, 2014, 4.00),
    (102, 'One Indian Girl',              1, 'Fiction',   249.00, 2016, 3.80),
    (103, '400 Days',                     1, 'Fiction',   349.00, 2021, 4.10),
    -- Amish Tripathi (author 2) — Mythology
    (104, 'Immortals of Meluha',          2, 'Mythology', 299.00, 2010, 4.50),
    (105, 'Secret of the Nagas',          2, 'Mythology', 299.00, 2011, 4.60),
    (106, 'Oath of the Vayuputras',       2, 'Mythology', 399.00, 2013, 4.70),
    -- Ruskin Bond (author 3) — Fiction + Biography
    (107, 'The Room on the Roof',         3, 'Fiction',   199.00, 2012, 4.40),
    (108, 'Rain in the Mountains',        3, 'Fiction',   249.00, 2015, 4.50),
    (109, 'Landour Days',                 3, 'Biography', 299.00, 2018, 4.30),
    -- Preeti Shenoy (author 4)
    (110, 'Life is What You Make It',     4, 'Fiction',   299.00, 2011, 4.20),
    (111, 'The One You Cannot Have',      4, 'Fiction',   349.00, 2013, 4.00),
    -- Devdutt Pattanaik (author 5) — Mythology
    (112, 'Jaya',                         5, 'Mythology', 499.00, 2014, 4.60),
    (113, 'Sita',                         5, 'Mythology', 449.00, 2016, 4.50),
    (114, 'My Gita',                      5, 'Mythology', 399.00, 2018, 4.40),
    -- James Clear (author 6) — Self-Help
    (115, 'Atomic Habits',                6, 'Self-Help', 349.00, 2018, 4.70),
    -- Yuval Harari (author 7) — History
    (116, 'Sapiens',                      7, 'History',   499.00, 2011, 4.60),
    (117, 'Homo Deus',                    7, 'History',   599.00, 2015, 4.40),
    (118, '21 Lessons',                   7, 'History',   549.00, 2018, 4.30),
    -- Alex Michaelides (author 8) — Fiction
    (119, 'The Silent Patient',           8, 'Fiction',   399.00, 2019, 4.50),
    (120, 'The Maidens',                  8, 'Fiction',   449.00, 2021, 4.00),
    -- Robert Kiyosaki (author 9) — Business (only 1 book)
    (121, 'Rich Dad Poor Dad',            9, 'Business',  299.00, 2000, 4.40),
    -- Malcolm Gladwell (author 10) — Business
    (122, 'Outliers',                    10, 'Business',  449.00, 2008, 4.50),
    (123, 'Blink',                       10, 'Business',  399.00, 2005, 4.30),
    (124, 'Talking to Strangers',        10, 'Business',  549.00, 2019, 4.10),
    -- One book with NULL rating (new release)
    (125, 'The Wager',                    7, 'History',   599.00, 2024, NULL);

-- ============================================================
-- sales — 40 rows across 5 Indian cities and 6 months of 2024
-- Some books have NO sales (used for LEFT JOIN anti-join demos)
-- ============================================================
CREATE TABLE sales (
    sale_id        INT PRIMARY KEY,
    book_id        INT,
    quantity       INT,
    sale_date      DATE,
    city           VARCHAR(30),
    customer_type  VARCHAR(15),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);

INSERT INTO sales VALUES
    (1001, 101, 3, '2024-01-15', 'Bengaluru', 'Retail'),
    (1002, 104, 2, '2024-01-18', 'Mumbai',    'Retail'),
    (1003, 115, 5, '2024-01-22', 'Bengaluru', 'Corporate'),
    (1004, 116, 4, '2024-01-25', 'Delhi',     'Retail'),
    (1005, 121, 2, '2024-01-28', 'Bengaluru', 'Student'),
    (1006, 115, 3, '2024-02-02', 'Chennai',   'Retail'),
    (1007, 112, 1, '2024-02-05', 'Mumbai',    'Retail'),
    (1008, 116, 2, '2024-02-10', 'Bengaluru', 'Retail'),
    (1009, 122, 3, '2024-02-14', 'Delhi',     'Corporate'),
    (1010, 101, 1, '2024-02-18', 'Hyderabad', 'Student'),
    (1011, 115, 6, '2024-02-22', 'Bengaluru', 'Corporate'),
    (1012, 104, 3, '2024-02-25', 'Chennai',   'Retail'),
    (1013, 105, 2, '2024-03-01', 'Bengaluru', 'Retail'),
    (1014, 119, 4, '2024-03-05', 'Mumbai',    'Retail'),
    (1015, 116, 1, '2024-03-10', 'Delhi',     'Student'),
    (1016, 121, 5, '2024-03-14', 'Bengaluru', 'Corporate'),
    (1017, 115, 2, '2024-03-18', 'Chennai',   'Student'),
    (1018, 112, 3, '2024-03-22', 'Bengaluru', 'Retail'),
    (1019, 122, 2, '2024-03-25', 'Mumbai',    'Retail'),
    (1020, 107, 1, '2024-03-28', 'Delhi',     'Retail'),
    (1021, 104, 4, '2024-04-02', 'Bengaluru', 'Retail'),
    (1022, 115, 3, '2024-04-05', 'Hyderabad', 'Corporate'),
    (1023, 116, 2, '2024-04-10', 'Chennai',   'Retail'),
    (1024, 119, 3, '2024-04-14', 'Bengaluru', 'Student'),
    (1025, 121, 1, '2024-04-18', 'Mumbai',    'Retail'),
    (1026, 122, 4, '2024-04-22', 'Delhi',     'Corporate'),
    (1027, 112, 2, '2024-04-25', 'Bengaluru', 'Retail'),
    (1028, 115, 5, '2024-05-01', 'Bengaluru', 'Corporate'),
    (1029, 104, 2, '2024-05-05', 'Hyderabad', 'Retail'),
    (1030, 116, 3, '2024-05-10', 'Mumbai',    'Retail'),
    (1031, 121, 2, '2024-05-14', 'Chennai',   'Student'),
    (1032, 105, 1, '2024-05-18', 'Bengaluru', 'Retail'),
    (1033, 122, 2, '2024-05-22', 'Delhi',     'Retail'),
    (1034, 119, 3, '2024-05-25', 'Bengaluru', 'Corporate'),
    (1035, 115, 4, '2024-06-02', 'Mumbai',    'Retail'),
    (1036, 116, 1, '2024-06-05', 'Chennai',   'Student'),
    (1037, 112, 2, '2024-06-10', 'Bengaluru', 'Retail'),
    (1038, 121, 3, '2024-06-14', 'Delhi',     'Corporate'),
    (1039, 115, 2, '2024-06-18', 'Bengaluru', 'Retail'),
    (1040, 104, 1, '2024-06-22', 'Hyderabad', 'Retail');

-- ============================================================
-- Verify
-- ============================================================
SELECT COUNT(*) AS authors_count FROM authors;   -- 10
SELECT COUNT(*) AS books_count   FROM books;     -- 25
SELECT COUNT(*) AS sales_count   FROM sales;     -- 40


-- ============================================================
-- Week 4 Assessment Solutions
-- Name : G. Mohit
-- ============================================================

USE bookmart;

-- ============================================================
-- SECTION A - Multiple Choice Questions
-- ============================================================

-- A1. What does LEFT JOIN do compared to INNER JOIN?
-- Answer: b) Returns all rows from the left table and matching rows from the right table (NULL where no match)

-- A2. When should you use LEFT JOIN instead of INNER JOIN?
-- Answer: c) When you need to preserve all rows from the primary table even if there are no matches

-- A3. Why is NATURAL JOIN generally discouraged in production code?
-- Answer: c) It silently joins on ALL columns with matching names — behaviour can change unexpectedly when the schema is modified

-- A4. When should you prefer UNION ALL over UNION?
-- Answer: b) When the two queries cannot produce overlapping rows, OR when performance matters more than deduplication

-- A5. What is the NOT IN + NULL trap?
-- Answer: b) If the subquery inside NOT IN returns any NULL value, the entire NOT IN silently returns zero rows

-- A6. What defines a correlated subquery?
-- Answer: b) The inner query references a column from the outer query, causing it to re-execute for each outer row

-- A7. Why can't you use WHERE with a window function alias directly?
-- Answer: b) WHERE runs BEFORE window functions are calculated, so the alias doesn't exist yet

-- A8. What is a CTE (Common Table Expression)?
-- Answer: b) A named temporary result set defined with the WITH clause, existing only for the duration of the query

-- ============================================================
-- SECTION B - Output Prediction
-- ============================================================

-- B1. How many rows does this query return?
-- SELECT * FROM books b INNER JOIN authors a ON b.author_id = a.author_id;
-- Answer: 25 rows (all 25 books have matching authors)

-- B2. How many rows does this query return?
-- SELECT a.name FROM authors a LEFT JOIN books b ON a.author_id = b.author_id WHERE b.book_id IS NULL;
-- Answer: 0 rows (all 10 authors have at least one book)

-- B3. How many rows does this self-join return, and who are they?
-- SELECT a.name AS author, m.name AS mentor FROM authors a JOIN authors m ON a.mentor_id = m.author_id;
-- Answer: 3 rows:
-- - Preeti Shenoy mentored by Chetan Bhagat
-- - Alex Michaelides mentored by Yuval Harari
-- - Malcolm Gladwell mentored by Yuval Harari

-- B4. How many rows does this UNION return?
-- SELECT name FROM authors WHERE country = 'India'
-- UNION
-- SELECT a.name FROM authors a JOIN books b ON a.author_id = b.author_id WHERE b.genre = 'Mythology';
-- Answer: 6 rows (Indian authors: Chetan, Amish, Ruskin, Preeti, Devdutt = 5; Mythology authors: Amish, Devdutt = 2; UNION deduplicates to 6 unique: Chetan, Amish, Ruskin, Preeti, Devdutt, Yuval)

-- B5. What single value does this query return?
-- SELECT COUNT(*) FROM books WHERE price > (SELECT AVG(price) FROM books);
-- Answer: 9 (books priced above average of ~376.52)

-- B6. How many rows does this query return?
-- SELECT * FROM books b WHERE NOT EXISTS (SELECT 1 FROM sales s WHERE s.book_id = b.book_id);
-- Answer: 14 rows (books with no sales: 103, 106, 108, 109, 111, 113, 114, 117, 118, 120, 123, 124, 125)

-- B7. What is the total_qty of the top-selling book (first row)?
-- SELECT b.title, SUM(s.quantity) AS total_qty FROM sales s JOIN books b ON s.book_id = b.book_id GROUP BY b.book_id ORDER BY total_qty DESC LIMIT 1;
-- Answer: Atomic Habits with total_qty = 30

-- B8. What does this query output for Business genre books?
-- SELECT title, price, RANK() OVER (PARTITION BY genre ORDER BY price DESC) AS rank_in_genre FROM books WHERE genre = 'Business';
-- Answer:
-- - Talking to Strangers, 549.00, rank 1
-- - Outliers, 449.00, rank 2
-- - Blink, 399.00, rank 3
-- - Rich Dad Poor Dad, 299.00, rank 4

-- ============================================================
-- SECTION C - Applied SQL
-- ============================================================

-- C1 - Basic Joins (INNER, LEFT, aggregate)

-- C1. Write a query using INNER JOIN to display each book's title alongside its author's name.
SELECT 
    b.title,
    a.name AS author_name
FROM books b
INNER JOIN authors a ON b.author_id = a.author_id;

-- C2. Write a LEFT JOIN query listing every author's name and every book they've written.
-- Authors with no books should still appear (once) with NULL for book columns.
SELECT 
    a.name AS author_name,
    b.title,
    b.genre,
    b.price
FROM authors a
LEFT JOIN books b ON a.author_id = b.author_id;

-- C3. Write a query to compute total revenue (sum of quantity × price) per genre. Sort by revenue descending.
SELECT 
    b.genre,
    SUM(s.quantity * b.price) AS total_revenue
FROM sales s
JOIN books b ON s.book_id = b.book_id
GROUP BY b.genre
ORDER BY total_revenue DESC;

-- C4. Write a query to find the single city that has generated the most revenue.
SELECT 
    s.city,
    SUM(s.quantity * b.price) AS total_revenue
FROM sales s
JOIN books b ON s.book_id = b.book_id
GROUP BY s.city
ORDER BY total_revenue DESC
LIMIT 1;

-- C2 - Extended Joins (RIGHT, FULL OUTER, SELF)

-- C5. Write a RIGHT JOIN query showing every book (via RIGHT JOIN from authors) alongside its author.
SELECT 
    a.name AS author_name,
    b.title,
    b.genre
FROM authors a
RIGHT JOIN books b ON a.author_id = b.author_id;

-- Explanation: The result count matches INNER JOIN (25 rows) because every book has an author - there are no orphan books.

-- C6. Write a FULL OUTER JOIN of authors and books using the UNION trick (since MySQL doesn't support FULL OUTER directly).
SELECT 
    a.author_id,
    a.name AS author_name,
    b.book_id,
    b.title
FROM authors a
LEFT JOIN books b ON a.author_id = b.author_id

UNION

SELECT 
    a.author_id,
    a.name AS author_name,
    b.book_id,
    b.title
FROM authors a
RIGHT JOIN books b ON a.author_id = b.author_id;

-- C7. Write a SELF JOIN query showing the name of every mentored author alongside their mentor's name.
SELECT 
    a.name AS author_name,
    m.name AS mentor_name
FROM authors a
JOIN authors m ON a.mentor_id = m.author_id;

-- C3 - Set Operations (CROSS, UNION, anti-join)

-- C8. Write a CROSS JOIN query generating every possible combination of city and customer_type from the sales table (use SELECT DISTINCT subqueries).
SELECT 
    cities.city,
    types.customer_type
FROM (SELECT DISTINCT city FROM sales) AS cities
CROSS JOIN (SELECT DISTINCT customer_type FROM sales) AS types;

-- C9. Write a UNION query combining: (a) all Indian authors, (b) all authors born after 1970. Result should be deduplicated.
SELECT name, country, born_year
FROM authors
WHERE country = 'India'

UNION

SELECT name, country, born_year
FROM authors
WHERE born_year > 1970;

-- C10. Write an anti-join query using LEFT JOIN + IS NULL to find all books that have NEVER been sold.
SELECT 
    b.book_id,
    b.title,
    b.author_id
FROM books b
LEFT JOIN sales s ON b.book_id = s.book_id
WHERE s.sale_id IS NULL;

-- C4 - Subqueries (scalar, IN, ANY/ALL, correlated)

-- C11. Write a scalar subquery to find all books priced above the overall average book price.
SELECT 
    book_id,
    title,
    price
FROM books
WHERE price > (SELECT AVG(price) FROM books);

-- C12. Write a query using IN with a subquery to show all sales of books whose genre is either 'History' or 'Mythology'.
SELECT 
    s.sale_id,
    s.quantity,
    s.sale_date,
    s.city,
    b.title,
    b.genre
FROM sales s
JOIN books b ON s.book_id = b.book_id
WHERE b.genre IN ('History', 'Mythology');

-- C13. Write a query using > ALL to find books priced higher than every single Fiction book.
SELECT 
    book_id,
    title,
    genre,
    price
FROM books
WHERE price > ALL (
    SELECT price 
    FROM books 
    WHERE genre = 'Fiction'
);

-- C14. Write a correlated subquery to find books priced above their genre's average price.
SELECT 
    b.book_id,
    b.title,
    b.genre,
    b.price
FROM books b
WHERE b.price > (
    SELECT AVG(b2.price)
    FROM books b2
    WHERE b2.genre = b.genre
);

-- C5 - EXISTS / NOT EXISTS

-- C15. Write an EXISTS query to find all authors who have written at least one book published after 2018.
SELECT 
    author_id,
    name,
    country
FROM authors a
WHERE EXISTS (
    SELECT 1
    FROM books b
    WHERE b.author_id = a.author_id
    AND b.published_year > 2018
);

-- C16. Write a NOT EXISTS query to find all authors who have never written a book in the 'Business' genre.
SELECT 
    author_id,
    name,
    country
FROM authors a
WHERE NOT EXISTS (
    SELECT 1
    FROM books b
    WHERE b.author_id = a.author_id
    AND b.genre = 'Business'
);

-- C17. Write a query using IN with a subquery to find all sales made for books written by Indian authors.
SELECT 
    s.sale_id,
    s.quantity,
    s.sale_date,
    s.city,
    b.title,
    a.name AS author_name,
    a.country
FROM sales s
JOIN books b ON s.book_id = b.book_id
WHERE b.author_id IN (
    SELECT author_id
    FROM authors
    WHERE country = 'India'
);

-- C6 - Window Functions (PARTITION, ROW_NUMBER, LAG, running total)

-- C18. Write a query showing every book alongside its genre's average price (using AVG OVER PARTITION BY) - all 25 rows should appear.
SELECT 
    b.book_id,
    b.title,
    b.genre,
    b.price,
    AVG(b.price) OVER (PARTITION BY b.genre) AS genre_avg_price
FROM books b;

-- C19. Write a query using ROW_NUMBER to find the top 2 highest-priced books in each genre.
SELECT 
    book_id,
    title,
    genre,
    price,
    row_num
FROM (
    SELECT 
        book_id,
        title,
        genre,
        price,
        ROW_NUMBER() OVER (PARTITION BY genre ORDER BY price DESC) AS row_num
    FROM books
) ranked
WHERE row_num <= 2;

-- C20. Using LAG, write a query showing each sale of book_id 115 (Atomic Habits) alongside the quantity of the previous sale (sorted by sale_date). The first sale should show NULL for previous quantity.
SELECT 
    sale_id,
    book_id,
    quantity,
    sale_date,
    LAG(quantity) OVER (ORDER BY sale_date) AS previous_quantity
FROM sales
WHERE book_id = 115
ORDER BY sale_date;

-- C21. Write a query using SUM() OVER (ORDER BY sale_date) to compute a running total of quantity across all sales.
SELECT 
    sale_id,
    book_id,
    quantity,
    sale_date,
    SUM(quantity) OVER (ORDER BY sale_date) AS running_total_quantity
FROM sales
ORDER BY sale_date;

-- C7 - CTEs & Synthesis

-- C22. Rewrite this query using a CTE (WITH clause) for readability. Compute total quantity sold per book, then join to book details showing title and total.
WITH book_sales AS (
    SELECT 
        book_id,
        SUM(quantity) AS total_quantity
    FROM sales
    GROUP BY book_id
)
SELECT 
    b.book_id,
    b.title,
    b.author_id,
    bs.total_quantity
FROM books b
JOIN book_sales bs ON b.book_id = bs.book_id;

-- C23. Write a multi-CTE query: first CTE computes revenue per genre, second CTE ranks genres by revenue using RANK(). Final SELECT shows genre, revenue, and rank.
WITH genre_revenue AS (
    SELECT 
        b.genre,
        SUM(s.quantity * b.price) AS total_revenue
    FROM sales s
    JOIN books b ON s.book_id = b.book_id
    GROUP BY b.genre
),
ranked_genres AS (
    SELECT 
        genre,
        total_revenue,
        RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank
    FROM genre_revenue
)
SELECT 
    genre,
    total_revenue,
    revenue_rank
FROM ranked_genres
ORDER BY total_revenue DESC;

-- C24. Write a comprehensive query: for each genre, show the top-selling book (by total quantity sold), its author's name, its total quantity, and the genre's total revenue. Use CTEs + window functions + joins. Sort by genre revenue descending.
WITH book_quantity AS (
    SELECT 
        b.book_id,
        b.title,
        b.author_id,
        b.genre,
        SUM(s.quantity) AS total_quantity
    FROM sales s
    JOIN books b ON s.book_id = b.book_id
    GROUP BY b.book_id, b.title, b.author_id, b.genre
),
ranked_books AS (
    SELECT 
        book_id,
        title,
        author_id,
        genre,
        total_quantity,
        ROW_NUMBER() OVER (PARTITION BY genre ORDER BY total_quantity DESC) AS rank_in_genre
    FROM book_quantity
),
genre_revenue AS (
    SELECT 
        b.genre,
        SUM(s.quantity * b.price) AS total_revenue
    FROM sales s
    JOIN books b ON s.book_id = b.book_id
    GROUP BY b.genre
)
SELECT 
    rb.genre,
    rb.title AS top_selling_book,
    a.name AS author_name,
    rb.total_quantity AS book_total_sold,
    gr.total_revenue AS genre_total_revenue
FROM ranked_books rb
JOIN authors a ON rb.author_id = a.author_id
JOIN genre_revenue gr ON rb.genre = gr.genre
WHERE rb.rank_in_genre = 1
ORDER BY gr.total_revenue DESC;

