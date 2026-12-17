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

-- Q15
SELECT b.title, CONCAT(a.first_name, ' ', a.last_name) AS author_fullName
FROM books b
JOIN authors a 
ON b.author_id = a.author_id;

-- Q16
SELECT b.title, g.name
FROM books b
JOIN genres g 
ON b.genre_id = g.genre_id;

-- Q17
SELECT o.order_id, o.order_date, CONCAT(c.first_name, ' ' , c.last_name) AS customer_fullName
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id;

-- Q18
SELECT b.title, oi.quantity, oi.unit_price
FROM books b
JOIN order_items oi
ON b.book_id = oi.book_id;

-- Q19
SELECT CONCAT(a.first_name, ' ' , a.last_name) AS author_fullName, count( b.title)
FROM authors a 
LEFT JOIN books b
ON a.author_id = b.author_id
GROUP BY author_fullName;

-- Q20
SELECT CONCAT( c.first_name, ' ' , c.last_name) AS customer_fullName, count(o.order_id) AS order_count
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY customer_fullName;

-- Q21
SELECT b.title, ROUND(avg(r.rating), 1) AS avg_rating
FROM books b 
JOIN reviews r 
ON b.book_id = r.book_id
GROUP BY title;

-- TIER 4
-- Q22
SELECT *
FROM Books 
WHERE price > (SELECT avg(price) FROM Books);

-- Q23
SELECT *
FROM books b
WHERE NOT EXISTS( SELECT 1 FROM order_items oi WHERE oi.book_id = b.book_id);

-- Q24
SELECT first_name, last_name
FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE c.customer_id = c.customer_id);

-- Q25
SELECT b.title, COUNT(r.review_id) AS review_count
FROM books b 
JOIN reviews r ON r.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY review_count DESC
LIMIT 1;

-- TIER 5

-- Q26
SELECT b.title, SUM(oi.quantity) AS total_sold
FROM books b
JOIN order_items oi
 ON oi.book_id = b.book_id
 GROUP BY b.book_id, b.title
 ORDER BY total_sold DESC
 LIMIT 1;

-- Q27
SELECT g.name AS genre_name, SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN books b ON oi.book_id = b.book_id
JOIN genres g ON b.genre_id = g.genre_id
GROUP BY g.genre_id, g.name
ORDER BY total_revenue DESC;

-- Q28
SELECT CONCAT(c.first_name, ' ' , c.last_name) AS customer_name,
SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC;

-- Q29
SELECT CONCAT(a.first_name, ' ' , a.last_name) AS author_name,
ROUND(avg(r.rating), 2) AS avg_rating
FROM authors a
JOIN books b ON b.author_id = a.author_id
JOIN reviews r ON r.book_id = b.book_id
GROUP BY a.author_id, a.first_name, a.last_name
ORDER BY avg_rating DESC
LIMIT 1;

-- Q30
SELECT g.name AS genre_name, b.title, b.price
FROM books b
JOIN genres g ON b.genre_id = g.genre_id
WHERE b.price = (SELECT max(price) FROM books b2 WHERE b2.genre_id = b.genre_id)
ORDER BY g.name;



