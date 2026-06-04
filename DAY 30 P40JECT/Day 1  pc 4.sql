/* QS :- Create a table to store student info (roll_no, name, city, marks).
      Insert following data in the table :-
      110, "adam", "Delhi", 76
      108, "bob", "Pune", 65
      103, "eve", "Mumbai", 94
      105, "ana", "Kolkata", 58
      107, "marcus", "Patna", 80  */
      
CREATE TABLE student (
  rollno INT PRIMARY KEY,
  name VARCHAR(30),
  city VARCHAR(30),
  marks INT
);
      
      
INSERT INTO student 
(rollno, name, city, marks)
VALUES
(110, "adam", "Delhi", 76),
(108, "bob", "Pune", 65),
(103, "eve", "Pune", 94),
(105, "ana", "Kolkata", 58),
(107, "marcus", "Patna", 80);

/* Qs:- 1 Select all students who scored 75+
		2 Find names all cities where students are from 
        3 find the maximum marks of students from each city
        4 find the average of of the class
        5 Add a new column grade assign grade such that */

SELECT * FROM student
WHERE marks > 75;

SELECT DISTINCT city
FROM student;

SELECT city, max(marks)
FROM student 
GROUP BY city;

SELECT avg(marks)
FROM student;

ALTER TABLE student
ADD COLUMN grade VARCHAR(2);

UPDATE student
SET grade = "O"
WHERE marks >= 80;

UPDATE student
SET grade = "A"
WHERE marks >= 70 AND marks < 80;

UPDATE student
SET grade = "B"
WHERE marks >= 60 AND marks < 70;

UPDATE student
SET grade = "C"
WHERE marks >= 50 AND marks < 60;

SELECT * FROM student;


