
-- =====================================================
-- SQL PRACTICE - DAY 03
-- Topics: Aggregate Functions, GROUP BY, HAVING
-- Database: SQLPractice
-- Table: Employees
-- =====================================================

USE SQLPractice;
GO


-- =====================================================
-- 1. COUNT() - COUNT TOTAL EMPLOYEES
-- =====================================================

SELECT COUNT(*) AS TotalEmployees
FROM Employees;


-- Count employees working in HR department

SELECT COUNT(*) AS TotalEmployees
FROM Employees
WHERE Department = 'HR';


-- =====================================================
-- 2. SUM() - CALCULATE TOTAL SALARY
-- =====================================================

SELECT SUM(Salary) AS TotalSalary
FROM Employees;


-- =====================================================
-- 3. AVG() - CALCULATE AVERAGE SALARY
-- =====================================================

SELECT AVG(Salary) AS AverageSalary
FROM Employees;


-- Calculate average salary of IT employees

SELECT AVG(Salary) AS AverageSalary
FROM Employees
WHERE Department = 'IT';


-- =====================================================
-- 4. MIN() - FIND MINIMUM SALARY
-- =====================================================

SELECT MIN(Salary) AS MinimumSalary
FROM Employees;


-- =====================================================
-- 5. MAX() - FIND MAXIMUM SALARY
-- =====================================================

SELECT MAX(Salary) AS MaximumSalary
FROM Employees;


-- =====================================================
-- 6. GROUP BY - TOTAL SALARY DEPARTMENT-WISE
-- =====================================================

SELECT
    Department,
    SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY Department;


-- Count employees department-wise

SELECT
    Department,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY Department;


-- Calculate average salary department-wise

SELECT
    Department,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;


-- =====================================================
-- 7. HAVING - FILTER GROUPS
-- =====================================================

-- Departments having average salary greater than 40000

SELECT
    Department,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department
HAVING AVG(Salary) > 40000;


-- Departments having more than one employee

SELECT
    Department,
    COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 1;


-- Departments having total salary greater than 75000

SELECT
    Department,
    SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY Department
HAVING SUM(Salary) > 75000;


-- =====================================================
-- 8. COMBINING AGGREGATE FUNCTIONS
-- =====================================================

-- Display departments having more than one employee,
-- along with employee count and average salary.

SELECT
    Department,
    COUNT(*) AS EmployeeCount,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 1;


-- =====================================================
-- END OF DAY 03
-- =====================================================
