USE bookstore;

-- TIER 1
-- Q1
SELECT title, price
FROM books
ORDER BY price DESC;

-- Q2
SELECT title, publication_year
FROM books
WHERE publication_year > 2000;

-- Q3
SELECT *
FROM customers
WHERE country = 'USA';

-- Q4
SELECT Distinct country
FROM customers;

-- Q5
SELECT title, price
FROM books
ORDER BY price
LIMIT 5;

-- Q6
SELECT *
FROM books
WHERE title LIKE '%Foundation%';

-- Q7
SELECT *
FROM books
WHERE stock_quantity = 0;
