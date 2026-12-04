-- ============================================
-- SQL PRACTICE - DAY 02
-- Topics: AND, OR, IN, BETWEEN, LIKE
-- Database: SQLPractice
-- Table: Employees
-- ============================================

USE SQLPractice;
GO

-- ============================================
-- 1. AND OPERATOR
-- ============================================

-- Employees working in IT AND earning more than 40000
SELECT *
FROM Employees
WHERE Department = 'IT'
  AND Salary > 40000;

-- Employees working in HR AND earning more than 36000
SELECT *
FROM Employees
WHERE Department = 'HR'
  AND Salary > 36000;


-- ============================================
-- 2. OR OPERATOR
-- ============================================

-- Employees working in HR OR IT
SELECT *
FROM Employees
WHERE Department = 'HR'
   OR Department = 'IT';

-- Employees working in IT OR earning more than 45000
SELECT *
FROM Employees
WHERE Department = 'IT'
   OR Salary > 45000;


-- ============================================
-- 3. IN OPERATOR
-- ============================================

-- Employees working in HR, IT, or Finance
SELECT *
FROM Employees
WHERE Department IN ('HR', 'IT', 'Finance');


-- ============================================
-- 4. BETWEEN OPERATOR
-- ============================================

-- Employees earning between 38000 and 50000 (inclusive)
SELECT *
FROM Employees
WHERE Salary BETWEEN 38000 AND 50000;


-- ============================================
-- 5. LIKE OPERATOR
-- ============================================

-- Names starting with S
SELECT *
FROM Employees
WHERE Name LIKE 'S%';

-- Names ending with a
SELECT *
FROM Employees
WHERE Name LIKE '%a';

-- Names containing h
SELECT *
FROM Employees
WHERE Name LIKE '%h%';

-- Names with a as the second character
SELECT *
FROM Employees
WHERE Name LIKE '_a%';


-- ============================================
-- 6. PRACTICE QUESTIONS
-- Write your own queries below each question.
-- ============================================

-- Q1. Find employees working in HR AND earning more than 36000.

SELECT * 
FROM Employees 
WHERE Department = 'HR' 
AND Salary > 36000;

-- Q2. Find employees working in IT OR earning less than 38000.

SELECT * 
FROM Employees 
WHERE Department = 'IT' 
OR Salary < 36000;

-- Q3. Find employees working in Finance AND earning
-- less than or equal to 45000.

SELECT * 
FROM Employees 
WHERE Department = 'Finance' 
AND Salary <= 45000;


-- Q4. Find employees earning more than 35000
-- AND less than 50000.

SELECT * 
FROM Employees 
WHERE Salary > 35000 
AND Salary < 50000;

-- Q5. Find employees working in HR OR Finance.

SELECT * 
FROM Employees 
WHERE Department = 'HR' 
OR Department = 'Finance';

-- Q6. Find employees whose names end with 'a'.

SELECT * 
FROM Employees 
WHERE Name LIKE '%a';

-- Q7. Find employees whose names contain 'h'.

SELECT * 
FROM Employees 
WHERE Name LIKE '%h%';

-- Q8. Find employees whose names have 'a' as the second character.

SELECT * 
FROM Employees 
WHERE Name LIKE '_a%';


-- ============================================
-- END OF DAY 02
-- ============================================
