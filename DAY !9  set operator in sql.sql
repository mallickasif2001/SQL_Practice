DROP TABLE IF EXISTS students_2023;
CREATE TABLE students_2023 (
	student_id INT PRIMARY KEY,
	student_name VARCHAR(100),
	course VARCHAR(50)
);

INSERT INTO students_2023 (student_id, student_name, course) VALUES
	(1, 'Aarav Sharma', 'Computer Science'),
	(2, 'Ihsita verma', 'Mechinical Engineering'),
	(3, 'Kabir Patel', 'Electronics'),
	(4, 'Anaya Desai', 'Civil Engineering'),
	(5, 'Rahul Gupta', 'Computer Science');

SELECT * FROM students_2023;


DROP TABLE IF EXISTS students_2024;
CREATE TABLE students_2024 (
	student_id INT PRIMARY KEY,
	student_name VARCHAR(100),
	course VARCHAR(50)
);

INSERT INTO students_2024 (student_id, student_name, course) VALUES
(3, 'Kabir Patel', 'Electronics'), --Same as students-2023
(4, 'Anaya Desai', 'civil Engineering'), --Same as students-2023
(5, 'Meera Rao', 'Computer Science'), 
(6, 'Vikram Singh', 'Mathe,atics'), 
(7, 'Sanaya Kapoor', 'Physics');

Select  * From students_2024;

--UNION -- Combines results, remove duplicates.
SELECT student_name, course
FROM students_2023
UNION 
SELECT student_name, course
FROM students_2024;


--UNION ALL -- Combines results, Keep duplicates.
SELECT student_name, course
FROM students_2023
UNION ALL
SELECT student_name, course
FROM students_2024;

--INTERSECT -- Returns common results in both tables.
SELECT student_name, course
FROM students_2023
INTERSECT 
SELECT student_name, course
FROM students_2024;


--EXCEPT -- Returns results in the first table but not in the second.
SELECT student_name, course
FROM students_2023
EXCEPT 
SELECT student_name, course
FROM students_2024;


