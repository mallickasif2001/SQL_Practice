-- Create Employee Table 1
CREATE TABLE Employees3 (
		employee_id SERIAL PRIMARY KEY,
		first_name VARCHAR(50),
		last_name VARCHAR(50),
		department_id INT
);

--Insert data into Employees
INSERT INTO Employees3 (first_name, last_name, department_id)
VALUES
('Rahul', 'Sharma', 101),
('Priya', 'Mehta', 102),
('Ankit', 'Verrma', 103),
('Asif', 'Mallick', NULL),
('Aman', 'Sharma', 101)


DELETE FROM Employees3;

ALTER SEQUENCE Employees3_employee_id_seq RESTART WITH 1;

SELECT * FROM Employees3;


--Create Department table 2
CREATE TABLE Departments (
		department_id INT PRIMARY KEY,
		department_name VARCHAR(50)
);

DROP TABLE IF EXISTS Departments;


--Insert Data into Departments
INSERT INTO Departments (department_id, department_name)
VALUES
(101, 'sales'),
(102, 'Marketing'),
(103, 'IT'),
(104, 'HR');

SELECT * FROM Departments;



-- 1. INNER JOIN - Retrive Employees3 and their department names where a match exixts.
SELECT  
	e.employee_id,
	e.first_name, 
	e.last_name, 
	d.department_id, 
	d.department_name
FROM 
	Employees3 e 
INNER JOIN 
	Departments d
ON 
	e.department_id=d.department_id;


-- 2. LEFT JOIN - Retrive all Employees3 and their department names, including those without a departments.

SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name
FROM 
    Employees3 e
LEFT JOIN 
    Departments d
ON 
    e.department_id = d.department_id;

-- 3. RIGHT JOIN - Retrive all departments and the Employees3 working in them names, including departments without.

SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    e.department_id,
    d.department_name
FROM 
    Employees3 e
RIGHT JOIN 
    Departments d
ON 
    e.department_id = d.department_id;





