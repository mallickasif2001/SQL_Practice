SELECT * FROM products;

--1. NOW() - Get Current Date and Time
SELECT NOW() AS CURRENT_DATETIME;

--2. CURRENT_DATE() -Get Current Date
SELECT CURRENT_DATE AS today_date;

SELECT Added_date, Current_date, (CURRENT_DATE- Added_Date) AS Days_diffrence
FROM products;


--3. EXTRACT() -Extract Parts of date
-- Extract the year, mont, and day from the added_date column.
SELECT product_name,
		EXTRACT(YEAR FROM added_date) AS Year_Added,
		EXTRACT(MONTH FROM added_date) AS Months_Added,
		EXTRACT(DAY FROM added_date) AS Day_Added
FROM products;


--4. AGE() - CAlculate Age Between Dates
-- Calculate the time diffrence between added_date and todday's date.
SELECT product_name,
	AGE(CURRENT_DATE, added_date) AS Age_since_added
FROM products;


--5. TO_CHAR() - Format dates as Strings
-- Format added_date in a custom format (DD-MM-YYYY).
SELECT product_name,
	 TO_CHAR(added_date, 'DD-MM-YYYY') AS FORMATED_DATE
FROM products;


--6. DATE_PART() - Get Specific Date Part
--Extract the day of the week from added_date.
SELECT product_name, added_date,
 		DATE_PART('dow', added_date) AS day_of_week
FROM products;


--7. DATE_TRUNC() -Truncate Date to precision
--Truncate added_date to the start of the month.
SELECT product_name, added_date,
		DATE_TRUNC('week', added_date) AS week_start,
		DATE_PART('isodow', added_date) AS day_of_week
FROM products;


--8. INTERVAL - Add or Subtract Time Intervals
--Add 6 months to the added_date.
SELECT product_name, added_date,
		added_date + INTERVAL '6 days' AS new_date
FROM products;


--9. CURRENT_TIME() - Get Current Time
--Retrive only the current time.
SELECT CURRENT_TIME AS  current_time;


--10. TO_DATE() - Convert String to Date
-- Convert a string to a date format.
SELECT TO_DATE('28-12-2001', 'DD-MM-YYYY') AS converted_date;
