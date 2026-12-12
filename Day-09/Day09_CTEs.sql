/*
SQL Practice - Day 09: Common Table Expressions (CTEs)
Database: SQLPractice
Topics: CTE basics, filtering, aggregation, joins, and multiple CTEs.

These queries use the existing Employees and Departments tables.
A CTE is available only to the single SQL statement immediately following its definition.
Separate multiple CTE definitions with commas.
*/

/* 1. Retrieve IT employees using a CTE */
;WITH ITEmployees AS
(
    SELECT Name, Salary, Department
    FROM Employees
    WHERE Department = 'IT'
)
SELECT Name, Salary, Department
FROM ITEmployees;


/* 2. Retrieve employees earning more than 40000 using a CTE */
;WITH HighSalaryEmployees AS
(
    SELECT Name, Salary, Department
    FROM Employees
    WHERE Salary > 40000
)
SELECT Name, Salary, Department
FROM HighSalaryEmployees;


/* 3. Find departments whose average salary is greater than 40000 */
;WITH DepartmentAverage AS
(
    SELECT Department, AVG(Salary) AS AverageSalary
    FROM Employees
    GROUP BY Department
)
SELECT Department, AverageSalary
FROM DepartmentAverage
WHERE AverageSalary > 40000;


/* 4. Retrieve employees from IT whose salary is greater than 35000 */
;WITH DepartmentSalary AS
(
    SELECT Name, Department, Salary
    FROM Employees
    WHERE Salary > 35000
)
SELECT Name, Department, Salary
FROM DepartmentSalary
WHERE Department = 'IT';


/* 5. Retrieve employees earning more than the overall company average */
;WITH EmployeeDetails AS
(
    SELECT *
    FROM Employees
)
SELECT *
FROM EmployeeDetails
WHERE Salary > (SELECT AVG(Salary) FROM Employees);


/* 6. Use a CTE with INNER JOIN to retrieve IT employee details */
;WITH EmployeeDepartmentDetails AS
(
    SELECT E.Name, E.Salary, D.DepartmentName
    FROM Employees AS E
    INNER JOIN Departments AS D
        ON E.DepartmentId = D.DepartmentId
)
SELECT Name, Salary, DepartmentName
FROM EmployeeDepartmentDetails
WHERE DepartmentName = 'IT';


/* 7. Use multiple CTEs to find employees earning more than their department average */
;WITH DepartmentAverage AS
(
    SELECT DepartmentId, AVG(Salary) AS AverageSalary
    FROM Employees
    GROUP BY DepartmentId
),
EmployeeDetails AS
(
    SELECT E.Name, E.Department, E.Salary, D.AverageSalary
    FROM Employees AS E
    INNER JOIN DepartmentAverage AS D
        ON E.DepartmentId = D.DepartmentId
)
SELECT Name, Department, Salary, AverageSalary
FROM EmployeeDetails
WHERE Salary > AverageSalary;


/* 8. Use multiple CTEs to find the highest-paid employee in each department */
;WITH DepartmentSalary AS
(
    SELECT DepartmentId, MAX(Salary) AS MaximumSalary
    FROM Employees
    GROUP BY DepartmentId
),
HighestPaidEmployees AS
(
    SELECT E.Name, E.Department, E.Salary, D.MaximumSalary
    FROM Employees AS E
    INNER JOIN DepartmentSalary AS D
        ON E.DepartmentId = D.DepartmentId
)
SELECT Name, Department, Salary, MaximumSalary
FROM HighestPaidEmployees
WHERE Salary = MaximumSalary;
