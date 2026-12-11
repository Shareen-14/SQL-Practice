/*
Day 08 - Correlated Subqueries
SQL Practice: Scenario descriptions and queries only.
*/

-- Scenario 1: Find employees who earn more than the average salary of their own department.
SELECT
    E1.Name,
    E1.Department,
    E1.Salary
FROM Employees AS E1
WHERE E1.Salary >
(
    SELECT AVG(E2.Salary)
    FROM Employees AS E2
    WHERE E2.DepartmentId = E1.DepartmentId
);


-- Scenario 2: Find employees who earn less than the average salary of their own department.
SELECT
    E1.Name,
    E1.Department,
    E1.Salary
FROM Employees AS E1
WHERE E1.Salary <
(
    SELECT AVG(E2.Salary)
    FROM Employees AS E2
    WHERE E2.DepartmentId = E1.DepartmentId
);


-- Scenario 3: Find the highest-paid employee in each department.
SELECT
    E1.Name,
    E1.Department,
    E1.Salary
FROM Employees AS E1
WHERE E1.Salary =
(
    SELECT MAX(E2.Salary)
    FROM Employees AS E2
    WHERE E2.DepartmentId = E1.DepartmentId
);


-- Scenario 4: Find the lowest-paid employee in each department.
SELECT
    E1.Name,
    E1.Department,
    E1.Salary
FROM Employees AS E1
WHERE E1.Salary =
(
    SELECT MIN(E2.Salary)
    FROM Employees AS E2
    WHERE E2.DepartmentId = E1.DepartmentId
);


-- Scenario 5: Find employees who earn more than at least one other employee in their own department.
SELECT
    E1.Name,
    E1.Department,
    E1.Salary
FROM Employees AS E1
WHERE EXISTS
(
    SELECT 1
    FROM Employees AS E2
    WHERE E2.DepartmentId = E1.DepartmentId
      AND E2.Salary < E1.Salary
);


-- Scenario 6: Find the highest-paid employee in each department using NOT EXISTS.
-- Include an employee only when no colleague in the same department earns a higher salary.
SELECT
    E1.Name,
    E1.Department,
    E1.Salary
FROM Employees AS E1
WHERE NOT EXISTS
(
    SELECT 1
    FROM Employees AS E2
    WHERE E2.DepartmentId = E1.DepartmentId
      AND E2.Salary > E1.Salary
);
