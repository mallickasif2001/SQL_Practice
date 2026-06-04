--SQL Project on Online Book Store.

--Create Database 
CREATE DATABASE onlineBookstore;

--Switch to the database 
\c OnlineBookstore;

-- Create 1st tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
	Book_ID SERIAL PRIMARY KEY,
	Title VARCHAR(100),
	Author VARCHAR(100),
	Genre VARCHAR(50),
	Published_Year INT,
	Price NUMERIC(10, 2),
	Stock INT
);

-- Create 2nd tables
DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
	Customer_ID SERIAL PRIMARY KEY,
	Name VARCHAR(100),
	Email VARCHAR(100),
	Phone VARCHAR(15),
	City VARCHAR(50),
	Country VARCHAR(150)
);

-- Create 3rd tables
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
	Order_ID SERIAL PRIMARY KEY,
	Customer_ID INT REFERENCES Customers(Customer_ID),
	Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
	Quantity INT,
	Total_Amount NUMERIC (10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

--Import Data into Books Tables
	COPY Books(Book_ID,	Title,	Author,	Genre,	Published_Year,	Price,	Stock)
	FROM 'C:\Program Files (x86)\MySQL\Books.csv'
	CSV HEADER;
	
--Import Data into Customers Tables
	COPY Customers(Customer_ID,	 Name, Email, Phone, City,	Country)
	FROM 'C:\Program Files (x86)\MySQL\Customers.csv'
	CSV HEADER;

--Import Data into Orders Tables
	COPY Orders(Order_ID, Customer_ID,	Book_ID, Order_Date, Quantity,	Total_Amount)
	FROM 'C:\Program Files (x86)\MySQL\Orders.csv'
	CSV HEADER;


-- 1) Retrieve all books in the "Fiction" genre.
		SELECT * FROM Books
 		WHERE genre = 'Fiction';

-- 2) Find books published after the year 1950.
		SELECT * FROM Books
 		WHERE Published_year > 1950;

-- 3) List all customers from the Canada.
		SELECT * FROM Customers
 		WHERE Country = 'Canada';

-- 4) Show orders placed in November 2023.
		SELECT * FROM Orders
 		WHERE order_date >= '2023-11-01'
		 AND order_date <= '2023-11-30';

-- 5) Retrieve the total stock of books available.
		SELECT SUM(stock) AS total_stock
		FROM Books;

-- 6) Find the details of the most expensive book.
		SELECT * FROM Books
		ORDER BY price DESC;

-- 6.1) Find the details of the most chepast book.
		SELECT * FROM Books
		ORDER BY price ASC;

-- 7) Show all customers who ordered more than 1 quantity of a book.
		SELECT c.customer_id, c.name, c.email, o.book_id, o.quantity
		FROM Customers c
		JOIN Orders o ON c.customer_id = o.customer_id
		WHERE o.quantity > 1;

-- 8) Retrieve all orders where the total amount exceeds $20.
		SELECT * FROM Orders
		WHERE total_amount > 20;

-- 9) List all genres available in the Books table.
		SELECT DISTINCT genre FROM Books;

-- 10) Find the book with the lowest stock.
		SELECT * FROM Books
        ORDER BY stock ASC;

-- 11) Calculate the total revenue generated from all orders.
		SELECT SUM(total_amount) AS total_revenue FROM Orders;


		                                                    --Advanced Questions


-- 12) Retrieve the total number of books sold for each genre.
		SELECT * FROM ORDERS;
		
		SELECT b.Genre, SUM(o.Quantity) AS Total_Books_sold
		FROM Orders o
        JOIN Books b ON o.book_id = b.book_id
        GROUP BY b.Genre;

-- 13) Find the average price of books in the "Fantasy" genre.
		SELECT AVG(price) AS average_price
		FROM Books
		WHERE genre = 'Fantasy';


-- 14) List customers who have placed at least 2 orders.
		SELECT customer_id, 
		COUNT(Order_id) AS ORDER_COUNT
		FROM Orders
		GROUP BY customer_id
		HAVING COUNT(Order_id) >= 2;


-- 15) Find the most frequently ordered book.
		SELECT b.book_id, b.title, SUM(o.quantity) AS total_sold
		FROM Books b
		JOIN Orders o ON b.book_id = o.book_id
		GROUP BY b.book_id, b.title
		ORDER BY total_sold DESC;

-- 16) Show the top 3 most expensive books of 'Fantasy' Genre.
		SELECT * FROM Books
		WHERE genre = 'Fantasy'
		ORDER BY price DESC
		LIMIT 3;

-- 17) Retrieve the total quantity of books sold by each author.
		SELECT b.author, SUM(o.quantity) AS total_books_sold
		FROM Books b
		JOIN Orders o ON b.book_id = o.book_id
		GROUP BY b.author;

-- 18) List the cities where customers who spent over $30 are located.
		SELECT DISTINCT c.city
		FROM Customers c
		JOIN Orders o ON c.customer_id = o.customer_id
		WHERE o.total_amount > 30;

-- 19) Find the customer who spent the most on orders.
		SELECT c.customer_id, c.name, SUM(o.total_amount) AS total_spent
		FROM Customers c
		JOIN Orders o ON c.customer_id = o.customer_id
		GROUP BY c.customer_id, c.name
		ORDER BY total_spent DESC;

-- 20) Calculate the stock remaining after fulfilling all orders.
		SELECT b.book_id, b.title, COALESCE(SUM(o.quantity), 0) AS order_quantity,
		  b.stock - COALESCE(SUM(o.quantity), 0) AS Remaining_Quantity
		FROM Books b
		LEFT JOIN Orders o ON b.book_id = o.book_id
		GROUP BY b.book_id, b.title, b.stock
		ORDER BY b.book_id;




