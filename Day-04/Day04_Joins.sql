-- =====================================================
-- SQL PRACTICE - DAY 04
-- Topics: Primary Key, Foreign Key, INNER JOIN,
--         LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN,
--         JOIN with WHERE and table aliases
-- Database: SQLPractice
-- Tables: Employees, Departments
-- =====================================================

USE SQLPractice;
GO

-- 1. VERIFY THE TABLES
SELECT * FROM Employees;
SELECT * FROM Departments;


-- 2. INNER JOIN
-- Returns only rows with matching values in both tables.

-- Display employee name and department name
SELECT
    Employees.Name,
    Departments.DepartmentName
FROM Employees
INNER JOIN Departments
    ON Employees.DepartmentId = Departments.DepartmentId;

-- Display employee name, salary and department name
SELECT
    Employees.Name,
    Employees.Salary,
    Departments.DepartmentName
FROM Employees
INNER JOIN Departments
    ON Employees.DepartmentId = Departments.DepartmentId;


-- 3. LEFT JOIN
-- Returns all rows from Employees and matching rows from Departments.
-- Unmatched Departments columns are NULL.

SELECT
    Employees.Name,
    Employees.Salary,
    Departments.DepartmentName
FROM Employees
LEFT JOIN Departments
    ON Employees.DepartmentId = Departments.DepartmentId;


-- 4. RIGHT JOIN
-- Returns all rows from Departments and matching rows from Employees.
-- Unmatched Employees columns are NULL.

SELECT
    Employees.Name,
    Employees.Salary,
    Departments.DepartmentName
FROM Employees
RIGHT JOIN Departments
    ON Employees.DepartmentId = Departments.DepartmentId;


-- 5. FULL OUTER JOIN
-- Returns all rows from both tables.
-- Unmatched columns are NULL.

SELECT
    Employees.Name,
    Employees.Salary,
    Departments.DepartmentName
FROM Employees
FULL OUTER JOIN Departments
    ON Employees.DepartmentId = Departments.DepartmentId;


-- 6. JOIN WITH WHERE
-- Display employees working in IT.

SELECT
    Employees.Name,
    Employees.Salary,
    Departments.DepartmentName
FROM Employees
INNER JOIN Departments
    ON Employees.DepartmentId = Departments.DepartmentId
WHERE Departments.DepartmentName = 'IT';


-- 7. TABLE ALIASES
-- E = Employees, D = Departments

SELECT
    E.Name,
    E.Salary,
    D.DepartmentName
FROM Employees AS E
INNER JOIN Departments AS D
    ON E.DepartmentId = D.DepartmentId;


-- =====================================================
-- 8. PRACTICE QUESTIONS AND SOLUTIONS
-- =====================================================

-- Q1. Display employee names and department names using INNER JOIN.

SELECT
    E.Name,
    D.DepartmentName
FROM Employees AS E
INNER JOIN Departments AS D
    ON E.DepartmentId = D.DepartmentId;


-- Q2. Display employee names, salaries and department names
-- using LEFT JOIN.

SELECT
    E.Name,
    E.Salary,
    D.DepartmentName
FROM Employees AS E
LEFT JOIN Departments AS D
    ON E.DepartmentId = D.DepartmentId;


-- Q3. Display all departments, including departments
-- that do not have employees, using RIGHT JOIN.

SELECT
    E.Name,
    D.DepartmentName
FROM Employees AS E
RIGHT JOIN Departments AS D
    ON E.DepartmentId = D.DepartmentId;


-- Q4. Display all employees and all departments
-- using FULL OUTER JOIN.

SELECT
    E.Name,
    D.DepartmentName
FROM Employees AS E
FULL OUTER JOIN Departments AS D
    ON E.DepartmentId = D.DepartmentId;


-- Q5. Display employee names and department names
-- for employees working in HR using JOIN and WHERE.

SELECT
    E.Name,
    D.DepartmentName
FROM Employees AS E
INNER JOIN Departments AS D
    ON E.DepartmentId = D.DepartmentId
WHERE D.DepartmentName = 'HR';


-- Q6. Rewrite an INNER JOIN query using table aliases.

SELECT
    E.Name,
    D.DepartmentName
FROM Employees AS E
INNER JOIN Departments AS D
    ON E.DepartmentId = D.DepartmentId;


-- =====================================================
-- END OF DAY 04
-- =====================================================
