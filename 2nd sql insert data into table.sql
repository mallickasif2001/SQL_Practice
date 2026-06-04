SELECT *FROM employee;

INSERT INTO employee(name, position, department, hire_date, salary)
		VALUES('Md Asif', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00'),
			   ('Md Sarvar', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00'),
			   ('Md Zaid', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00'),
			   ('Md Aslam', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00'),
			   ('Md Shoaib', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00'),
			   ('Md Tauhid', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00'),
			   ('Md Amber', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00'),
			   ('Md Waqqar', 'Web Devloper', 'Software Engineer', '2024-05-01', '65000.00');

TRUNCATE TABLE employee;

TRUNCATE TABLE employee RESTART IDENTITY;