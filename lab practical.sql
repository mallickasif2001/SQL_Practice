DROP TABLE IF EXISTS Salesmen;

CREATE TABLE  IF NOT EXISTS Salesmen (
    SNUM INT PRIMARY KEY,
    SNAME VARCHAR(50) NOT NULL,
    CITY VARCHAR(50),
	COMMISSION DECIMAL(5,2) CHECK (COMMISSION >= 0)
);



INSERT INTO Salesmen (SNUM, SNAME, CITY, COMMISSION) VALUES
(1001, 'Piyush', 'London', 12.00),
(1002, 'Sejal', 'Surat', 13.00),
(1004, 'Miti', 'London', 11.00),
(1007, 'Rajesh', 'Baroda', 15.00),
(1003, 'Anand', 'New Delhi', 10.00);

SELECT * FROM Salesmen;

CREATE TABLE Customers (
    CNUM INT PRIMARY KEY,
    CNAME VARCHAR(50),
    CITY VARCHAR(50),
    RATING INT,
    SNUM INT,
    FOREIGN KEY (SNUM) REFERENCES Salesmen(SNUM)
);


INSERT INTO Customers (CNUM, CNAME, CITY, RATING, SNUM) VALUES
(2001, 'Harsh', 'London', 100, 1001),
(2002, 'Gita', 'Rome', 200, 1003),
(2003, 'Lalit', 'Surat', 200, 1002),
(2004, 'Govind', 'Bombay', 300, 1002),
(2006, 'Chirag', 'London', 100, 1001),
(2008, 'Chinmay', 'Surat', 300, 1007),
(2007, 'Pratik', 'Rome', 100, 1004);

SELECT * FROM Customers;


-- Create the Orders table
CREATE TABLE Orders (
    ONUM INT PRIMARY KEY,
    AMOUNT DECIMAL(10, 2),
    ODATE DATE,
    CNUM INT,
    SNUM INT,
    FOREIGN KEY (CNUM) REFERENCES Customers(CNUM),
    FOREIGN KEY (SNUM) REFERENCES Salesmen(SNUM)
);

-- Insert data into Orders
INSERT INTO Orders (ONUM, AMOUNT, ODATE, CNUM, SNUM) VALUES
(3001, 18.69, '1997-03-10', 2008, 1007),
(3003, 767.19, '1997-03-10', 2001, 1001),
(3002, 1900.10, '1997-03-10', 2007, 1004),
(3005, 5160.45, '1997-03-10', 2003, 1002),
(3006, 1098.16, '1997-03-10', 2008, 1007),
(3009, 1713.23, '1997-04-10', 2002, 1003),
(3007, 75.75, '1997-04-10', 2004, 1002),
(3008, 4723.00, '1997-05-10', 2006, 1001),
(3010, 1309.95, '1997-06-10', 2004, 1002),
(3011, 9891.88, '1997-06-10', 2006, 1001);

SELECT * FROM Orders;

-- Write queries :-
-- 1. Produce the order no, amount and date of all orders.
SELECT ONUM, AMOUNT, ODATE
FROM Orders;

-- 2. Give all the information about all the customers with salesman number 1001.
SElECT * FROM Customers
WHERE SNUM = 1001;

-- 3. Display the following information in the order of city, sname, snum and commission.
SELECT CITY, SNAME, SNUM, COMMISSION
FROM Salesmen
ORDER BY CITY, SNAME, SNUM, COMMISSION;

-- 4. List of rating followed by the name of each customer in Surat.
SELECT RATING, CNAME
FROM Customers
WHERE CITY = 'Surat';

-- 5. List of snum of all salesmen with orders in order table without any duplicates.
SELECT DISTINCT SNUM
FROM Orders;

-- 6. List of all orders for more than Rs. 1000.
SELECT *FROM Orders
WHERE AMOUNT > 1000;


-- 7. List of names and cities of all salesmen in London with commissionabove 10%.
SELECT SNAME, CITY FROM Salesmen
WHERE CITY = 'London' AND COMMISSION > 10;

-- 8.List all customers whose names begins with a letter 'C'.
SELECT *FROM Customers
WHERE CNAME LIKE 'C%';

-- 9. List all customers whose names begins with letter 'A' to 'G'.
SELECT *FROM Customers
WHERE CNAME >= 'A' AND CNAME < 'H';

-- 10. List all orders with zero or NULL amount.
SELECT *FROM Orders
WHERE AMOUNT = 0 OR AMOUNT IS NULL;


-- 11.Find out the largest orders of salesman 1002 and 1007.
SELECT ONUM, AMOUNT, SNUM FROM Orders
WHERE SNUM IN (1002, 1007)
ORDER BY AMOUNT DESC
LIMIT 2;

-- Largest order for salesman 1002
SELECT ONUM, AMOUNT
FROM Orders
WHERE SNUM = 1002
ORDER BY AMOUNT DESC
LIMIT 1;

-- Largest order for salesman 1007
SELECT ONUM, AMOUNT
FROM Orders
WHERE SNUM = 1007
ORDER BY AMOUNT DESC
LIMIT 1;


-- 12. Count all orders of October 3, 1997.
SELECT COUNT(*) AS OrderCount
FROM Orders
WHERE ODATE = '1997-10-03';

-- 13. Calculate the total amount ordered.
SELECT SUM(AMOUNT) AS TotalAmount
FROM Orders;

-- 14. Calculate the average amount ordered.
SELECT AVG(AMOUNT) AS AverageAmount
FROM Orders;

-- 15. Count the no. of salesmen currently having orders.
SELECT COUNT(DISTINCT SNUM) AS SalesmenCount
FROM Orders;

-- 16. List all salesmen with their % of commission.
SELECT SNAME, COMMISSION
FROM Salesmen;







