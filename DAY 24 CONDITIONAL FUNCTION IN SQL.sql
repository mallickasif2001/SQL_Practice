SELECT * FROM products;

--this is the use of case statement

/* Q1. CASE Function - Categorizing Based on conditions 
        we will categorize products into price ranges:
		
Expensive if the price is greater than or equal to 50,000.
Moderate if the price is between 10,000 and 49,999.
Affordable if the price is less than 10,000.
*/
SELECT product_name, price,
		CASE
			WHEN price>=5000 THEN 'Expensive'
			WHEN price>=10000 AND Price<=49999 THEN 'Moderate'
			ELSE 'Affordable'
		END AS Price_category
FROM products;


-- we will calssify products based on quantity available     
-- Q2: In stock if quantity is 10 or more
SELECT product_name, quantity,
    CASE 
        WHEN quantity >= 10 THEN 'In Stock'
        WHEN quantity > 0 AND quantity < 10 THEN 'Low Stock'
        ELSE 'Out of Stock'
    END AS stock_status
FROM products;


-- Q3: Limited Stock if quantity is between 5 and 9. 
SELECT product_name, quantity,
    CASE 
        WHEN quantity >= 10 THEN 'In Stock'
        WHEN quantity BETWEEN 5 AND 9 THEN 'Limited Stock'
        WHEN quantity BETWEEN 1 AND 4 THEN 'Low Stock'
        ELSE 'Out of Stock'
    END AS stock_status
FROM products;


-- Q4: Out of Stock Soon if quantity is less than 5.
SELECT product_name, quantity,
    CASE 
        WHEN quantity >= 10 THEN 'In Stock'
        WHEN quantity BETWEEN 5 AND 9 THEN 'Limited Stock'
		WHEN quantity > 0 AND quantity < 5 THEN 'Out of Stock Soon'
        ELSE 'Out of Stock Soon'
    END AS stock_status
FROM products;


--Q5: check if category name contains Electronics item or Furniture Items or  accessory item using like
SELECT product_name, category,
    CASE
        WHEN category LIKE 'Electronics%' THEN 'Electronic Item'
        WHEN category LIKE 'Furniture%' THEN 'Furniture Item'
        ELSE 'Accessory Item'
    END AS category_Status
FROM products;



