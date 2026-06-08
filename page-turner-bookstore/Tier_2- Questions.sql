/*Tier 2 — Summarizing Data
Skills: COUNT, SUM, AVG, MIN, MAX, GROUP BY, HAVING*/
-- Q8.
	/*SELECT SUM(Stock_Quantity) as Books_On_Hand, Title
    FROM Books
    GROUP BY Stock_Quantity, Title
    HAVING Stock_Quantity > 0;*/
    
-- Q9.
	/*SELECT ROUND(AVG(b.Price),2) as Average_Price
    FROM Books b;*/
    
-- Q10.
	/*SELECT MIN(b.price) as Lowest_Book_Price, MAX(b.Price) as Highest_Book_Price
    FROM Books b;*/
    
-- Q11.
	/*SELECT b.Genre_Id, COUNT(*) as Books_In_Genre
    FROM Books b
    GROUP BY b.Genre_Id;*/
    
-- BONUS:(Stretch the moment you're comfortable: show the genre name instead of its id — that needs ajoin, which is Tier 3.)
	 /*SELECT g.`Name` , COUNT(*) as Books_In_Genre
    FROM Books b
    JOIN Genres g ON g.Genre_Id = b.Genre_Id
    GROUP BY b.Genre_Id;*/
    
-- Q12.
	/*SELECT SUM(b.Stock_Quantity) as Books_In_Stock, g.`Name`
    FROM Books b
    JOIN Genres g ON g.Genre_Id = b.Genre_Id
    GROUP BY b.Genre_Id;*/
    
-- Q13.
	/*SELECT g.`Name`, COUNT(b.Genre_Id) as Number_Of_Books
    FROM Books b
    JOIN Genres g ON g.Genre_Id = b.Genre_Id
    GROUP BY b.Genre_Id
    HAVING COUNT(b.genre_Id) > 3;*/
    
-- Q14.
	/*SELECT c.Customer_Id, c.First_Name, COUNT(o.`Status`) as Status_Notifer
    FROM `Orders` o
    JOIN Customers c ON c.Customer_Id = o.Customer_Id
    GROUP BY o.Customer_Id;*/
    