/*
Day 05 - Advanced Joins - Part B
Topic: CROSS JOIN
*/

/*
Scenario 1:
Display every employee paired with every department.
*/
SELECT
    E.Name AS EmployeeName,
    D.DepartmentName
FROM Employees AS E
CROSS JOIN Departments AS D;


/*
Scenario 2:
Display every employee paired with every department location.
*/
SELECT
    E.Name AS EmployeeName,
    L.LocationName
FROM Employees AS E
CROSS JOIN DepartmentLocations AS L;
