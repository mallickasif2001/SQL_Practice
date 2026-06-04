-- Function in sql 
-- A function in SQL is a set of instructions that takes input, performs a task, and returns a single value.
-- Aggregate function perform calculationj on a set of values and return a single value 

DROP TABLE IF EXISTS products;
CREATE TABLE products (
	product_id SERIAL PRIMARY KEY,
	Product_name VARCHAR(100),
	category VARCHAR(50),
	price NUMERIC(10,2),
	quantity INT,
	added_date DATE,
	discount_rate NUMERIC(5, 2)
);

INSERT INTO products (product_name, category, price, quantity, added_date, discount_rate) VALUES
('Laptop', 'Electronics', 75000.50, 10, '2024-1-15', 10.00),
('SmartPhone', 'Electronics', 45000.50, 25, '2024-2-20', 05.00),
('HeadPhones', 'Accessories', 1500.50, 50, '2022-3-14', 15.00),
('office chair', 'Furniture', 5500.50, 20, '2024-4-12', 20.00),
('Desk', 'Furniture', 8000.50, 15, '2024-5-10', 12.00),
('Monitor', 'Electronics', 12000.50, 08, '2021-6-04', 08.00),
('Printer', 'Electronics', 95000.50, 05, '2020-7-15', 07.00),
('Mouse', 'Electronics', 750.50, 40, '2025-8-30', 10.00),
('Keyboard', 'Accessories', 1250.50, 35, '2024-9-24', 10.00),
('Tablet', 'Electronics', 30000.50, 12, '2024-10-22', 05.00);

SELECT * FROM products;


-- Total qauntity of your product.
SELECT SUM(quantity) AS total_quantity
FROM products;


SELECT SUM(quantity) AS quantity_of_ele
FROM products
WHERE category='Electronics' AND price > 20000;

--Total Number of products.
SELECT COUNT(*) AS total_products
FROM products;

--Count with condition.
SELECT COUNT(*) AS total_products
FROM products
WHERE product_name LIKE '%phone%';

-- Average Price of Products
SELECT AVG(price) AS average_price
FROM products;

-- Average Price of Products with conditions.
SELECT COUNT(*) AS total_products
FROM products
WHERE product_name LIKE '%phone%';

-- Average Price of Products
SELECT AVG(price) AS average_price
FROM products;

-- Average Price of Products with conditions.
SELECT AVG(price) AS average_price
FROM products
WHERE category='Accessories' OR added_date > '2024-02-01';


--maximum and minimum price
SELECT MAX(price) AS Max_Price,
		MIN(Price) AS Min_Price
FROM products;
