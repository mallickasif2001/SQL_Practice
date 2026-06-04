--DELETING TABLE
DROP TABLE IF EXISTS users;

--CREATING TABLE
CREATE TABLE users(
	user_id INT PRIMARY KEY,
	name VARCHAR(50) NOT NULL,
	email VARCHAR(100) UNIQUE,
	age INTEGER CHECK (age >= 18),
	reg_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--INSERTING DATA INTO TABLE
INSERT INTO users (user_id, name, email,age)
VALUES (1, 'Md Asif', 'mallickasif2000@gmail.com', 25);

--INSERTING DATA INTO TABLE 2
INSERT INTO users (user_id, name, email,age)
VALUES (2, 'Laiba Usmani', 'laibausamni2003@gmail.com', 22);

--INSERTING DATA INTO TABLE 3
INSERT INTO users (user_id, name, email,age)
VALUES (3, 'MD Zaid', 'zaidmallick2003@gmail.com', 23);


--INSERTING DATA INTO TABLE 4
INSERT INTO users (user_id, name, email,age)
VALUES (4, 'Aslam sheikh', 'aslamsheikh2004@gmail.com', 20);

--INSERTING DATA INTO TABLE 5
INSERT INTO users (user_id, name, email,age)
VALUES (5, 'Babar Khan', 'babarkhan2001@gmail.com', 24);



SELECT * FROM users;