CREATE TABLE employee2(
	employee_id INT PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	position VARCHAR(50),
	department VARCHAR(50),
	hire_date DATE,
	salary NUMERIC(10,2)
);

SELECT * FROM employee2;

INSERT INTO employee2(employee_id, name, position, department, hire_date, salary)
		VALUES('101','Md Asif', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00'),
			   ('102', 'Md Sarvar', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00'),
			   ('103', 'Md Zaid', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00'),
			   ('104', 'Md Aslam', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00'),
			   ('105', 'Md Shoaib', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00'),
			   ('106', 'Md Tauhid', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00'),
			   ('107', 'Md Amber', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00'),
			   ('108', 'Md Waqqar', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00');
DELETE FROM employee2
WHERE employee_id=105;

ALTER TABLE employee2
DROP COLUMN salary;

DROP TABLE IF EXISTS employee2;

 