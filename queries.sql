-- Delete old tables (if exist)
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

-- 1) CREATE TABLES
CREATE TABLE Employees (
    EmpID INT,
    Name TEXT,
    Department TEXT,
    Salary INT
);

CREATE TABLE Departments (
    DeptID INT,
    Department TEXT,
    Location TEXT
);

-- 2) INSERT DATA
INSERT INTO Employees VALUES
(1, 'Aditya', 'HR', 40000),
(2, 'Rohan', 'Sales', 55000),
(3, 'Meera', 'HR', 60000),
(4, 'Asha', 'IT', 70000),
(5, 'Karan', 'Sales', 30000);

INSERT INTO Departments VALUES
(101, 'HR', 'Mumbai'),
(102, 'Sales', 'Delhi'),
(103, 'IT', 'Bangalore');

-- SHOW TABLES
SELECT * FROM Employees;
SELECT * FROM Departments;

-- 3) LOGICAL OPERATORS

-- AND Example
SELECT * FROM Employees
WHERE Department = 'HR' AND Salary > 45000;

-- OR Example
SELECT * FROM Employees
WHERE Department = 'HR' OR Department = 'IT';

-- NOT Example
SELECT * FROM Employees
WHERE Department != 'Sales';

-- 4) ARITHMETIC FUNCTIONS

SELECT SUM(Salary) AS Total_Salary FROM Employees;
SELECT AVG(Salary) AS Average_Salary FROM Employees;
SELECT COUNT(EmpID) AS Total_Employees FROM Employees;

-- 5) ORDER BY Queries

SELECT * FROM Employees
ORDER BY Salary DESC;

SELECT * FROM Employees
ORDER BY Name ASC;
