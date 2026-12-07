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
