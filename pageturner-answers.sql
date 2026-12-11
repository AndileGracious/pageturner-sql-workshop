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

-- TIER 2

-- Q8
SELECT count(*)
FROM books;

-- Q9
SELECT ROUND(avg(price), 2)
FROM books;

-- Q10
SELECT max(price) AS highest_price, min(price) AS highest_price
FROM books;

-- Q11
SELECT g.genre_id, count(b.genre_id)
FROM books b
JOIN genres g
ON b.genre_id = g.genre_id
GROUP BY genre_id;

-- Q12
SELECT genre_id, sum(stock_quantity) AS total_stock
FROM books
GROUP BY genre_id;

-- Q13
SELECT genre_id, count(*) AS book_count
FROM books
GROUP BY genre_id
HAVING count(*) > 3;

-- Q14
SELECT status, count(*) AS order_count
FROM orders
GROUP BY status;

-- TIER 3

