/* QS:-  Create a database for your college.
      Create a table named Teacher to store (id, name, subject, salary)
      Insert following data in the table:-
       23, "ajay", "math", 50000
       47, "chetan", "eng", 48000
       18, "bob", "comp", 58000
       08, "eve", "science", 60000
       56, "amber", "Physics", 75000  */
       
       
CREATE DATABASE IF NOT EXISTS college2;
USE college2;

CREATE TABLE Teacher (
  id INT PRIMARY KEY,
  name VARCHAR(50),
  subject VARCHAR(50),
  salary INT
);

INSERT INTO teacher 
(id, name, subject, salary)
VALUES
(23, "ajay", "math", 50000),
(47, "chetan", "eng", 48000),
(18, "bob", "comp", 58000),
(08, "eve", "science", 60000),
(56, "amber", "Physics", 75000);

SELECT * FROM teacher;


/* QUESTION 1:- Select teacher whose salary is more than 55k
         2:- Rename the salary column of teacher table to ctc
         3:- Update salary of all teachers by giving them an incremnet of 25%
         4:- Add a new column for teacher called city. The default city should be  " Gurgaon"
         5:- Delete the salary column for teacher table */ 
         
         
SELECT * FROM Teacher;
-- WHERE salary > 55000;

ALTER TABLE Teacher
CHANGE COLUMN salary ctc INT;

UPDATE Teacher
SET ctc = ctc + ctc * 0.25;

ALTER TABLE teacher
ADD COLUMN city VARCHAR(50) DEFAULT "Gurgaon";

