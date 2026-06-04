SELECT * FROM employee13;

--Q1:- Bonous salary 10% calculated code.

SELECT first_name, 
		salary, (salary*0.10) AS Bonus
FROM employee13;

--Q2:- Calculate the annual salary and salary incrementby 5% show the monthly new salary as well.

SELECT first_name, last_name, salary,
		(salary*12) AS annual_salary,
		(salary*0.05) AS increment_salary,
		(salary + salary*0.05) AS new_salary
FROM employee13;
