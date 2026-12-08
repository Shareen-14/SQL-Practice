/*
    SQL Practice - Day 05
    Topic: Advanced JOINs

    Note: This file contains only practice scenarios and their queries.
    It uses the tables and sample data already created during practice.
*/

/* ============================================================
   Scenario 1: Display each employee with their manager.
   Employees without a manager should not appear.
   ============================================================ */
SELECT
    E.EmployeeName AS EmployeeName,
    M.EmployeeName AS ManagerName
FROM EmployeeHierarchy AS E
INNER JOIN EmployeeHierarchy AS M
    ON E.ManagerId = M.EmployeeId;


/* ============================================================
   Scenario 2: Display all employees with their managers,
   including employees who do not have a manager.
   ============================================================ */
SELECT
    E.EmployeeName AS EmployeeName,
    M.EmployeeName AS ManagerName
FROM EmployeeHierarchy AS E
LEFT JOIN EmployeeHierarchy AS M
    ON E.ManagerId = M.EmployeeId;


/* ============================================================
   Scenario 3: Display employees who report directly to Rahul.
   ============================================================ */
SELECT
    E.EmployeeName AS EmployeeName,
    M.EmployeeName AS ManagerName
FROM EmployeeHierarchy AS E
INNER JOIN EmployeeHierarchy AS M
    ON E.ManagerId = M.EmployeeId
WHERE M.EmployeeName = 'Rahul';


/* ============================================================
   Scenario 4: Display each employee with their department
   name and department location.
   ============================================================ */
SELECT
    E.Name AS EmployeeName,
    D.DepartmentName,
    L.LocationName
FROM Employees AS E
INNER JOIN Departments AS D
    ON E.DepartmentId = D.DepartmentId
INNER JOIN DepartmentLocations AS L
    ON D.DepartmentId = L.DepartmentId;


/* ============================================================
   Scenario 5: Display every employee with department and
   location details, even when department or location details
   do not have a matching row.
   ============================================================ */
SELECT
    E.Name AS EmployeeName,
    D.DepartmentName,
    L.LocationName
FROM Employees AS E
LEFT JOIN Departments AS D
    ON E.DepartmentId = D.DepartmentId
LEFT JOIN DepartmentLocations AS L
    ON D.DepartmentId = L.DepartmentId;


/* ============================================================
   Scenario 6: Display every department with its employees
   and location, including departments without employees
   or without a matching location.
   ============================================================ */
SELECT
    D.DepartmentName,
    E.Name AS EmployeeName,
    L.LocationName
FROM Departments AS D
LEFT JOIN Employees AS E
    ON D.DepartmentId = E.DepartmentId
LEFT JOIN DepartmentLocations AS L
    ON D.DepartmentId = L.DepartmentId;


/* ============================================================
   Scenario 7: Display employees who belong to the IT
   department, along with department name and location.
   ============================================================ */
SELECT
    E.Name AS EmployeeName,
    D.DepartmentName,
    L.LocationName
FROM Employees AS E
INNER JOIN Departments AS D
    ON E.DepartmentId = D.DepartmentId
INNER JOIN DepartmentLocations AS L
    ON D.DepartmentId = L.DepartmentId
WHERE D.DepartmentName = 'IT';


/* ============================================================
   Scenario 8: Display employees who belong to the HR
   department, along with department name and location.
   ============================================================ */
SELECT
    E.Name AS EmployeeName,
    D.DepartmentName,
    L.LocationName
FROM Employees AS E
INNER JOIN Departments AS D
    ON E.DepartmentId = D.DepartmentId
INNER JOIN DepartmentLocations AS L
    ON D.DepartmentId = L.DepartmentId
WHERE D.DepartmentName = 'HR';

-- End of Day 05 practice.
