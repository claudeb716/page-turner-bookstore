/*Tier 5 — Stretch Challenges
These combine joins, grouping, and subqueries. This is where the real thinking is — don't worry if
they take some real effort.*/
-- Q26. Which single book has sold the most total copies (sum of quantities across all orders)? Show the title and the total copies sold.
/*SELECT b.title, COUNT(oi.quantity) as Copies_Sold
FROM order_items oi
JOIN books b ON b.book_id = oi.book_id
JOIN orders o ON o.order_id = oi.order_id
GROUP BY b.book_id, b.title
ORDER BY Copies_Sold DESC;*/

-- Q27.
/*SELECT g.`name`, SUM(oi.unit_price * oi.quantity) as Total_Revenue
FROM order_items oi
JOIN books b ON b.book_id= oi.book_id
JOIN genres g ON g.genre_id = b.genre_id
GROUP By b.genre_id
ORDER BY Total_Revenue DESC;*/

-- Q28.
/*SELECT c.first_name, c.last_name, SUM(oi.quantity * oi.unit_price) as Total_Spent
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.`status` = "Completed"
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY Total_Spent DESC;*/

/*SELECT c.first_name, c.last_name, SUM(oi.quantity * oi.unit_price) as Total_Spent
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY Total_Spent DESC;*/

-- Q29. Which author has the highest average review rating across all of their books?
/*SELECT a.first_name, a.last_name, AVG(r.rating) As Highest_Rating
FROM reviews r
JOIN books b ON b.book_id = r.book_id
JOIN authors a ON a.author_id = b.author_id
GROUP BY a.author_id
ORDER BY Highest_Rating DESC
LIMIT 1;*/

/*SELECT a.first_name, a.last_name
FROM reviews r
JOIN books b ON b.book_id = r.book_id
JOIN authors a ON a.author_id = b.author_id
GROUP BY a.author_id,a.first_name, a.last_name
HAVING AVG(r.rating) = (
SELECT AVG(rating)
FROM reviews)
LIMIT 1;*/

-- Q30. (Hard) For each genre, find the most expensive book in that genre — show the genre name, the book title, and its price.
/*SELECT g.`name`, b.title, b.price
FROM books b
JOIN genres g ON g.genre_id = b.genre_id
WHERE b.price = (
SELECT MAX(price)
FROM books)
ORDER BY g.`name`;*/