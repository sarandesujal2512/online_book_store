create DATABASE onlinebookstore_db;
USE onlinebookstore_db;
SHOW TABLES;

select * From books;
SELECT * FROM customers;
SELECT * FROM orders;


#1. Retrieve all books in the “Fiction” genre.
select * FROM books where Genre = 'Fiction';

#2. Find books published after the year 1950.
SELECT * FROM books WHERE Published_Year > 1950;

#3. List all customers from Canada.
SELECT * FROM customers WHERE Country = 'Canada';

#4. Show orders placed in November 2023.
SELECT * FROM Orders WHERE Order_Date >= '2023-11-01' AND Order_Date < '2023-12-01';

#5. Retrieve the total stock of books available.
select SUM(Stock) 'total stock' FROM books;

#6. Find the details of the most expensive book.
SELECT * FROM books ORDER BY Price DESC LIMIT 1;

#7. Show all customers who ordered more than 1 quantity of a book.
select * FROM orders where Quantity > 1;

#8. Retrieve all orders where the total amount exceeds $20.
select * FROM orders WHERE Total_Amount > 20;

#9. List all distinct genres in the bookstore.
select distinct Genre FROM books;

#10. Find the book with the lowest stock available.
SELECT * FROM books ORDER BY Stock ASC LIMIT 10;

#11. Calculate the total revenue from all orders.
select SUM(round(Total_Amount)) FROM orders;

#12. Retrieve the total number of books sold for each genre.
select b.Genre,sum(o.Quantity) 'total book'
FROM books b  JOIN orders o  
ON b.Book_ID = o.Book_ID
GROUP BY b.Genre;

#13. Find the average price of books in the “Fantasy” genre.
SELECT AVG(Price) FROM books where Genre = 'Fantasy';

#14. List customers who have placed at least 2 orders.
select customer_id, count(order_id) order_count 
from orders group by customer_id 
having count(order_id) >= 2;

#15. Find the most frequently ordered book.
SELECT b.Title,sum(o.Quantity) 'total_order'
FROM books b JOIN orders o
ON b.Book_ID = o.Book_ID
Group BY b.Book_ID,b.Title
ORDER BY total_order DESC LIMIT 1;

#16. Show the top 3 most expensive books of the “Fantasy” genre.
SELECT * FROM books WHERE Genre = 'Fantasy' ORDER BY Price DESC LIMIT 3;

#17. Retrieve the total quantity of books sold by each author.
SELECT b.Author,sum(o.Quantity) 'total_no_book'
FROM books b JOIN orders o
ON b.Book_ID = o.Book_ID
GROUP BY b.Author;

#18. List the cities of customers who spent over $30.
select distinct c.city,sum(o.Total_Amount) as Total_Spent 
from customers c join orders o 
on c.customer_id = o.customer_id 
group by c.customer_id,c.city
having sum(o.Total_Amount)>30;

#19. Find the customer who spent the most on orders.
SELECT c.Customer_ID, c.Name, SUM(o.Total_Amount) AS Total_Spent
FROM Customers c JOIN Orders o 
ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Name
ORDER BY Total_Spent DESC
LIMIT 1;

#20. Calculate the stock remaining after fulfilling all orders
SELECT b.Book_ID,b.Title,b.Stock AS Initial_Stock, 
COALESCE(SUM(o.Quantity), 0) AS Order_Quantity,
b.Stock - COALESCE(SUM(o.Quantity), 0) AS Remaining_Stock
FROM Books b
LEFT JOIN Orders o ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID, b.Title, b.Stock;





































