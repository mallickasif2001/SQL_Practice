--Drop the table if it already exists
DROP TABLE IF EXISTS employees;
--Create the employees table
CREATE TABLE employees(
	employee_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50)NOT NULL,
	last_name VARCHAR(50)NOT NULL,
	department VARCHAR(50),
	salary DECIMAL(10,2)CHECK(salary>0),
	joining_date DATE NOT NULL,
	age INT CHECK(age>=18) 
);

SELECT * FROM employees;

--Insert Some sample data into the `employees`table
--Insert data into emplyees table 
INSERT INTO employees(first_name, last_name, department, salary, joining_date, age) VALUES
	('Asif', 'mallick', 'IT', 60000.0, '2024-02-05', 29),
	('Tauhid', 'khan', 'HR', 75000.0, '2022-02-05', 32),
	('Abdul', 'Razique', 'Finance', 65000.0, '2018-02-05', 36),
	('Faiz', 'Ansari', 'Developers', 50000.0, '2020-02-05', 38),
	('Zaid', 'Alam', 'Operation', 40000.0, '2025-02-05', 40),
	('Shoaib', 'Pathan', 'IT', 80000.0, '2023-02-05', 27);

-- Assignment Question 
--Q1:- Retrive all employees, first_names and their departments.
		SELECT first_name, department FROM employees;

--Q2:- Update the salary of all employees in IT Department by increasing it by 10%.
		UPDATE employees
		SET salary=salary + (salary*0.1)
		WHERE department ='IT';

--Q3:- Delete all employees who are older than 34 years.
		DELETE FROM  employees
		WHERE age>34;

--Q4:- Add a new column  email to the employees table.
		ALTER TABLE employees
		ADD COLUMN email VARCHAR(100);

--Q5:- Rename the department column to the dept_name.
		ALTER TABLE employees
		RENAME COLUMN department TO dept_name;

--Q6:- Retrive the name of employees who joined after january 1, 2021.
		SELECT first_name, last_name, joining_date FROM employees
		WHERE joining_date > '2021-02-05';
		
--Q7:- Change the data type of the salary  column to integer.
		ALTER TABLE employees
		ALTER COLUMN salary  TYPE INTEGER USING salary::INTEGER;

--Q8:- List all employees with their age and salary in descending order of salary.
		SELECT first_name, last_name, age, salary FROm employees
		ORDER BY salary DESC;

--Q9:- Insert a new employees with the following details:- 
           -- ('Waqqar', 'Yonos', 'IT', 90000.0, '2024-02-05', 25),
		   INSERT INTO employees(first_name, last_name, dept_name, salary, joining_date, age)
		   VALUES('Waqqar', 'Yonos', 'IT', 90000.0, '2024-02-05', 25);

--Q10:- Update age of employees +1 to every employee.
		UPDATE employees
		SET age=age+1;


SELECT * FROM employees;