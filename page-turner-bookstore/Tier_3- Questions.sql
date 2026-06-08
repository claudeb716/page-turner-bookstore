/*Tier 3 — Combining Tables with JOINs
Skills: INNER JOIN, LEFT JOIN, joining 3+ tables, grouping across joins*/
-- Q15.
	/*SELECT b.Title, a.First_Name, a.Last_Name
    FROM Books b
    JOIN Authors a ON a.Author_Id = b.Author_Id
    ORDER By a.Last_Name ASC;*/
	
-- Q16.
	/*SELECT b.Title, g.`Name`
    FROM Books b
    JOIN Genres g ON g.Genre_Id = b.Genre_Id
    ORDER By b.Genre_Id ASC;*/

-- Q17.
	/*SELECT o.Order_Id, o.Order_Date, c.First_Name, c.Last_Name
    FROM `Orders` o
    JOIN Customers c ON c.Customer_Id = o.Customer_Id
    ORDER By o.Customer_Id ASC;*/

-- Q18.
	/*SELECT oi.Order_item_Id, b.Title, oi.Quantity, oi.Unit_Price
    FROM Order_Items oi
    JOIN Books b ON b.Book_id = oi.Book_Id
    ORDER By oi.Order_item_Id ASC, b.Title ASC;*/

-- Q19.
	/*SELECT a.First_Name, a.Last_Name, COUNT(*) as Books_Written
    FROM Authors a
    JOIN Books b ON b.Author_Id = a.Author_Id
    GROUP By a.Author_Id;*/

-- Q20. 
	/*SELECT c.First_Name, c.Last_Name, COUNT(c.Customer_Id) as Orders_Placed
    FROM `Orders` o
    JOIN Customers c ON c.Customer_Id = o.customer_Id
    WHERE c.Customer_Id >= 0
    GROUP BY o.Customer_Id;*/
    
-- Q21.
	/*SELECT b.Title, ROUND(AVG(r.rating)) as Average_Rating
    FROM Reviews r
    LEFT JOIN Books b ON b.Book_Id = r.Book_Id
    INNER JOIN Authors a ON a.Author_Id = b.Author_Id
    GROUP BY b.Book_Id, b.Title;*/
    