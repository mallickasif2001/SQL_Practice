SELECT * FROM employee13;

--USING AND OPERATOR 
SELECT * FROM employee13
WHERE age>=40 AND salary >=50000;



--USING OR OPERATOR
SELECT * FROM employee13
WHERE age>60 OR salary >=90000;



--USING NOT
SELECT * FROM employee13
WHERE NOT (department='HR');

