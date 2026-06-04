CREATE DATABASE IF NOT EXISTS instagram;

USE instagram;

CREATE TABLE user (
   id INT,
   age INT,
   name VARCHAR(30) NOT NULL,
   email VARCHAR(50) UNIQUE,
   followers INT DEFAULT 0,
   following INT,
   CONSTRAINT CHECK (age >= 13),
   PRIMARY KEY (id)
);

INSERT INTO user 
(id, age, name, email, followers, following)
VALUES
(1, 14, "adam", "adam@yahoo.in", 123, 145),
(2, 15, "bob", "bob@gmail.com", 200, 256),
(3, 16, "casy", "casey@gmail.com", 400, 653),
(4, 18, "aman", "aman@gmail.com", 200, 426),
(5, 13, "ram", "ram@gmail.com", 400, 623);

INSERT INTO user 
(id, age, name, email, followers, following)
VALUES
(6, 17, "tauhid", "tauhid@yahoo.in", 1423, 1425),
(7, 21, "asif", "asif@gmail.com", 2050, 2056),
(8, 19, "eve", "eve@gmail.com", 4000, 6533);

ALTER TABLE user 
ADD COLUMN city VARCHAR(25) DEFAULT "Patna";

ALTER TABLE user 
DROP COLUMN age;

ALTER TABLE instauser 
RENAME TO user;

ALTER TABLE user 
CHANGE COLUMN followers subscriber INT DEFAULT 0;

ALTER TABLE user 
MODIFY subscriber INT DEFAULT 5;

DELETE FROM user 
WHERE age = 13;

UPDATE user 
SET followers = 600 
WHERE age = 16;

SELECT * FROM user;

SET SQL_SAFE_UPDATES = 0;

SELECT min(age)
FROM user;

SELECT age, max(followers)
FROM user
GROUP BY age
HAVING max(followers) > 200
ORDER by age DESC;

SELECT  age, followers 
FROM user
WHERE age + 15 AND followers > 200;


SELECT id, name, age, email FROM user;
SELECT DISTINCT age FROM user;
SELECT * FROM post;


TRUNCATE table post;
DROP TABLE post;

CREATE TABLE post (
   id INT PRIMARY KEY,
   content VARCHAR(100),
   user_id INT,
   FOREIGN KEY (user_id) REFERENCES user (id)
);


