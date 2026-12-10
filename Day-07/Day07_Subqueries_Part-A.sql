/*
Day 07 - Subqueries - Part A

Topics covered:
- Basic subqueries with aggregate functions
- IN and NOT IN operators
- Subqueries using related tables
- EXISTS and NOT EXISTS
*/

/* Scenario 1: Find employees earning more than the average salary. */
SELECT
    Name,
    Salary
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);


/* Scenario 2: Find employees earning less than the average salary. */
SELECT
    Name,
    Salary
FROM Employees
WHERE Salary < (
    SELECT AVG(Salary)
    FROM Employees
);


/* Scenario 3: Find the highest-paid employee. */
SELECT
    Name,
    Salary
FROM Employees
WHERE Salary = (
    SELECT MAX(Salary)
    FROM Employees
);


/* Scenario 4: Find the lowest-paid employee. */
SELECT
    Name,
    Salary
FROM Employees
WHERE Salary = (
    SELECT MIN(Salary)
    FROM Employees
);


/* Scenario 5: Find employees whose salary matches a salary earned by an HR employee. */
SELECT
    Name,
    Salary,
    Department
FROM Employees
WHERE Salary IN (
    SELECT Salary
    FROM Employees
    WHERE Department = 'HR'
);


/* Scenario 6: Find employees whose salary does not match any salary earned by an HR employee. */
SELECT
    Name,
    Salary,
    Department
FROM Employees
WHERE Salary NOT IN (
    SELECT Salary
    FROM Employees
    WHERE Department = 'HR'
);


/* Scenario 7: Find employees who do not belong to the HR department using DepartmentId. */
SELECT
    E.Name,
    E.Department
FROM Employees AS E
WHERE E.DepartmentId NOT IN (
    SELECT DepartmentId
    FROM Departments
    WHERE DepartmentName = 'HR'
);


/* Scenario 8: Find departments that have at least one employee. */
SELECT
    D.DepartmentName
FROM Departments AS D
WHERE EXISTS (
    SELECT 1
    FROM Employees AS E
    WHERE E.DepartmentId = D.DepartmentId
);


/* Scenario 9: Find departments that have at least one employee earning more than 40000. */
SELECT
    D.DepartmentName
FROM Departments AS D
WHERE EXISTS (
    SELECT 1
    FROM Employees AS E
    WHERE E.DepartmentId = D.DepartmentId
      AND E.Salary > 40000
);


/* Scenario 10: Find departments that have no employee earning more than 40000. */
SELECT
    D.DepartmentName
FROM Departments AS D
WHERE NOT EXISTS (
    SELECT 1
    FROM Employees AS E
    WHERE E.DepartmentId = D.DepartmentId
      AND E.Salary > 40000
);
