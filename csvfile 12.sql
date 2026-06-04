DROP TABLE IF EXISTS employee12

CREATE TABLE employee12(
	employee_id INT PRIMARY KEY,
	first_name VARCHAR(20) NOT NULL,
	last_name  VARCHAR(20) NOT NULL,
	email VARCHAR(50),
	department VARCHAR(20),
	salary NUMERIC(10,2),
	joining_date DATE,
	age INT

);

SELECT * FROM employee12;

COPY
employee12(employee_id, first_name, last_name,	email, department, salary, joining_date, age)
FROM 'C:\Program Files (x86)\MySQL\employee_data_cleaned_final.csv'
DELIMITER','
CSV HEADER;



