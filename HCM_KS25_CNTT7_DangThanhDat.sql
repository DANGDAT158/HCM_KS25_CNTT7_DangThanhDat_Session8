CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE Departments (
   dept_id INT PRIMARY KEY AUTO_INCREMENT,
   dept_name VARCHAR(100) NOT NULL,
   location VARCHAR(100)   
);

CREATE TABLE Employees (
   emp_id INT PRIMARY KEY AUTO_INCREMENT,
   emp_name VARCHAR(100) NOT NULL,
   gender INT DEFAULT 1,
   birth_date DATE,
   salary DECIMAL(12, 2),
   dept_id INT,
   
   FOREIGN KEY(dept_id) REFERENCES Departments(dept_id) ON UPDATE CASCADE
);

CREATE TABLE Projects (
   project_id INT PRIMARY KEY AUTO_INCREMENT,
   project_name VARCHAR(150) NOT NULL,
   emp_id INT,
   start_date DATE DEFAULT (CURRENT_DATE),
   end_date DATE,
   
   FOREIGN KEY(emp_id) REFERENCES Employees(emp_id)
);

ALTER TABLE Employees
ADD email VARCHAR(100) UNIQUE;

ALTER TABLE Projects
MODIFY project_name VARCHAR(200) NOT NULL;

/*
ALTER TABLE Projects
MODIFY start_date DATE DEFAULT (CURRENT_DATE) CHECK(end_date >= start_date);
*/

INSERT INTO Departments
VALUES 
(1, 'IT', 'Ha Noi'),
(2, 'HR', 'HCM'),
(3, 'Marketing', 'Da Nang');

INSERT INTO Employees
VALUES
(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
(2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
(3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
(4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

INSERT INTO Projects
VALUES
(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
(103, 'Marketing Campaign', 4, '2024-03-01', NULL);

SET SQL_SAFE_UPDATES = 0;
UPDATE Departments
SET salary = salary + 200
WHERE dept_name = 'IT';

UPDATE Projects
SET end_date = '2024-12-31'
WHERE end_date IS NULL;
SET SQL_SAFE_UPDATES = 1;

DELETE FROM Projects 
WHERE start_date < '2024-02-01';

SELECT emp_name, email,
	CASE 
         WHEN gender = 1 THEN 'Nam'
         WHEN gender = 0 THEN 'Nữ'
	END AS gender_name
FROM Employees;