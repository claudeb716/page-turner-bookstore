/*Tier 4 — Subqueries & Nested Questions
Skills: subqueries in WHERE, NOT IN / NOT EXISTS, combining everything*/
-- Q22.
	/*SELECT b.Book_Id, b.Title, b.Price as Books_Price_Above_Avg
    FROM Books b
    WHERE b.Price > (
    SELECT AVG(ap.Price)
    FROM Books ap)
    ORDER BY b.Price ASC;*/
    
-- Q23.
	/*SELECT b.Title, b.Stock_Quantity
	FROM Books b
	WHERE NOT EXISTS (
    SELECT * 
    FROM Order_Items oi 
    WHERE oi.Book_Id = b.Book_Id
);*/

-- Q24.
	/*SELECT c.Customer_Id, c.First_Name, c.Last_Name
	FROM Customers c
	WHERE NOT EXISTS (
    SELECT * 
    FROM `Orders` o
    WHERE o.Customer_Id = c.Customer_Id
);*/

	/*SELECT c.Customer_Id, c.First_Name, c.Last_Name
FROM Customers c
LEFT JOIN `Orders` o ON o.Customer_Id = c.Customer_Id
WHERE o.Order_Id IS NULL;*/

-- Q25.
	/*SELECT b.Title, COUNT(r.Rating) As Total_Reviews
    FROM Books b
    JOIN Reviews r ON r.book_id = b.Book_Id
    GROUP BY b.Book_Id, b.Title
    ORDER BY Total_Reviews DESC;*/
    
	/*SELECT b.Book_Id, b.Title
FROM Books b
WHERE NOT EXISTS (
    SELECT *
    FROM Reviews r
    WHERE r.Book_Id = b.Book_Id)
	GROUP BY b.Book_Id
    HAVING COUNT(b.Book_Id) >= 1;*/
    