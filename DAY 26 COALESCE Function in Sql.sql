SELECT * FROM products;

ALTER TABLE products
ADD COLUMN discount_price NUMERIC(10,2);

-- How to discount price in sql 
UPDATE products
SET discount_price = NULL
WHERE product_name IN('Laptop', 'SamrtPhone', 'Desk', 'Monitor');

UPDATE products
SET discount_price = price*0.9
WHERE product_name Not IN('Laptop', 'SamrtPhone', 'Desk', 'Monitor');

SELECT product_name, Price, discount_price
FROM products;


SELECT product_name,
		COALESCE(discount_price, price) AS Final_price
FROM products;


