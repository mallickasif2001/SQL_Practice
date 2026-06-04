-- Drop the table if it already exist 
DROP TABLE IF EXISTS users;


 --create the users table 
CREATE TABLE IF NOT EXISTS users(
	user_id SERIAL PRIMARY KEY,
	username VARCHAR(50) NOT NULL,
	email VARCHAR(100) NOT NULL,
	age INT, 
	city VARCHAR(50)

 );

 SELECT * FROM users;

 -- Insert 5 sample user into the user table

 INSERT INTO users (username, email, age, city)VALUES
 		('Asif', 'asif2000@gmail.com', 22, 'Patna'),
		 ('Tauhid', 'tm2000@gmail.com', 27, 'kolkata'),
		 ('Amber', 'am2000@gmail.com', 26, 'punjab'),
		 ('Akram', 'akuu2000@gmail.com', 25, 'bihar'),
		 ('Mallick', 'malllick2000@gmail.com', 24, 'chennai'),
		 ('faizan', 'faizan2000@gmail.com', 23, 'bhopal'),
		 ('Waqqar', 'waqquu2000@gmail.com', 22, 'hyderabad'),
		 ('laiba', 'laiba2000@gmail.com', 21, 'mumbai');

SELECT username, city FROM users;

UPDATE users
SET age=24
WHERE username='Asif';

SELECT * FROM users;

SELECT * FROM users ORDER BY username ASC;

UPDATE users
SET city='Kashmir'
WHERE age>25;

UPDATE users
SET age=24, City='bhopal'
WHERE username='laiba';

UPDATE users
SET age=Age+1
WHERE email LIKE '%@gmail.com';

DELETE FROM users WHERE user_id=6;


-- To Rename the username column to full_name

ALTER TABLE users
RENAME COLUMN username TO full_name;

SELECT * FROM users ORDER BY User_id ASC;


--To change the  age column's data type from INT to SMALLINT

ALTER TABLE users
ALTER COLUMN age TYPE SMALLINT;

-- TO Add NOT NULL Constraint to city column

ALTER TABLE users
ALTER COLUMN city SET NOT NULL;


--Adding CHECK constraint  to age column


ALTER TABLE users
DROP CONSTRAINT age;

ALTER TABLE users
ADD CONSTRAINT age CHECK(age>=18);

INSERT INTO users (full_name, email, age, city)VALUES
		('Ahmad', 'asif2000@gmail.com', 18, 'Patna');

ALTER TABLE users
RENAME to customers;

SELECT * FROM customers ORDER BY User_id ASC;

