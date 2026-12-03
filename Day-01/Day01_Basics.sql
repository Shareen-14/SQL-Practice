
-- ============================================
-- SQL PRACTICE - DAY 01
-- Topics: SQL Fundamentals
-- Database: SQLPractice
-- ============================================

-- 1. Create Database
CREATE DATABASE SQLPractice;
GO

-- 2. Select Database
USE SQLPractice;
GO

-- 3. Create Employees Table
CREATE TABLE Employees
(
    EmployeeId INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

-- 4. Insert Sample Records
INSERT INTO Employees (Name, Department, Salary)
VALUES
('Rahul', 'IT', 40000),
('Priya', 'HR', 35000),
('Amit', 'IT', 50000),
('Neha', 'Finance', 45000),
('Sneha', 'HR', 38000);

-- ============================================
-- SELECT QUERIES
-- ============================================

-- 5. Display All Records
SELECT * FROM Employees;

-- 6. Display Specific Columns
SELECT Name, Salary FROM Employees;

-- 7. Display Employee Details
SELECT EmployeeId, Name, Department
FROM Employees;

-- ============================================
-- WHERE CLAUSE
-- ============================================

-- 8. Find IT Employees
SELECT *
FROM Employees
WHERE Department = 'IT';

-- 9. Salary Greater Than 40000
SELECT *
FROM Employees
WHERE Salary > 40000;

-- 10. Salary Equal To 35000
SELECT *
FROM Employees
WHERE Salary = 35000;

-- 11. Salary Less Than 40000
SELECT *
FROM Employees
WHERE Salary < 40000;

-- 12. Department Not Equal To HR
SELECT *
FROM Employees
WHERE Department <> 'HR';

-- 13. Salary Less Than Or Equal To 40000
SELECT *
FROM Employees
WHERE Salary <= 40000;

-- ============================================
-- ORDER BY
-- ============================================

-- 14. Highest Salary First
SELECT *
FROM Employees
ORDER BY Salary DESC;

-- 15. Lowest Salary First
SELECT *
FROM Employees
ORDER BY Salary ASC;

-- 16. Employee ID Descending
SELECT *
FROM Employees
ORDER BY EmployeeId DESC;
