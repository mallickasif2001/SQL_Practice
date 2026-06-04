SELECT * FROM employee12;


-- Find employees where the emailncolumn is null (if applicable)
SELECT first_name, last_name, email
FROM employee12
WHERE email IS NULL;

--List employees sorted by the salary in DESCINDING ORDER.
SELECT first_name, last_name, salary
FROM employee12
ORDER BY salary DESC;

--Retrive the top 5 highest employees.
SELECT first_name, last_name, salary
FROM employee12
ORDER BY salary DESC
LIMIT 5;

--Retrive a list of unique departments.
SELECT COUNT (DISTINCT department) AS DEP_UNIQUE_COUNT
FROM employee12;

