SELECT * FROM products;


--Q1:-  Assign  unique Row number to each product within the same category.
SELECT product_name, category, price,
		DENSE_RANK()  over(PARTITION BY category ORDER BY price DESC) AS Ranking
FROM Products;