/*Tier 1 — Querying a Single Table
Skills: SELECT, WHERE, ORDER BY, DISTINCT, LIMIT, LIKE*/
-- Q1. 
	/*SELECT b.Title, b.Price
    FROM Books b
    ORDER BY b.Price DESC;*/

-- Q2. 
	/*SELECT b.Title, b.Publication_Year
    FROM Books b
    WHERE b.Publication_Year > 2000;*/
    
-- Q3. 
	/*SELECT *
    FROM customers
    WHERE country = 'USA';*/
    
-- Q4. 
	/*SELECT c.Country, COUNT(c.Country) As Customers_In_Country
    FROM Customers c
    GROUP BY c.Country;*/
    
-- Q5.
	/*SELECT Title, price
    FROM Books
    ORDER BY price ASC
    LIMIT 5;*/
    
-- Q6.
	/*SELECT b.Title
    FROM Books b
    WHERE b.Title = "Foundation"
    ORDER BY b.Title ASC;*/
    
-- Q7.
	/*SELECT DISTINCT b.Title, b.Stock_Quantity
    FROM Books b
    WHERE b.Stock_Quantity = 0
    ORDER BY b.Title;*/
    