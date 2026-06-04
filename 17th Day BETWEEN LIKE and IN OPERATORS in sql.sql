SELECT * FROM employee13;

--Q1:- REtrive employees whose salary is between 40,000 and 60,000. - Use Between operators .
SELECT first_name, last_name, salary, department
FROM employee13
WHERE salary BETWEEN 40000 and 60000;

--Q2:- Find employees whose email addresses end with gmail.com - use Like operators .

SELECT first_name, last_name, email, department
FROM employee13
WHERE email LIKE '%@gmail.com';

--FIND NAME WITH ALPHABETs.
SELECT first_name FROM employee13
WHERE first_name LIKE 'A%';


--Q3:- retrive employees who belong to either the in'Finance' or 'Marketing' departments-- Use in Operators.
SELECT first_name, last_name, email, department
FROM employee13
WHERE department IN ('Finance','Marketing');


