/*
SQL Practice - Day 10
Topics: UNION, UNION ALL, CASE Expressions
Database: SQLPractice
*/

/*
1. UNION - Retrieve employee names from IT and HR departments.
UNION combines result sets and removes duplicate rows.
*/
SELECT Name
FROM Employees
WHERE Department = 'IT'

UNION

SELECT Name
FROM Employees
WHERE Department = 'HR';


/*
2. UNION - Retrieve employee names from IT and Finance departments.
*/
SELECT Name
FROM Employees
WHERE Department = 'IT'

UNION

SELECT Name
FROM Employees
WHERE Department = 'Finance';


/*
3. UNION ALL - Retrieve employee names from IT and HR departments,
keeping duplicate rows if any exist.
*/
SELECT Name
FROM Employees
WHERE Department = 'IT'

UNION ALL

SELECT Name
FROM Employees
WHERE Department = 'HR';


/*
4. UNION ALL - Combine the same IT result twice to demonstrate
that UNION ALL retains duplicate rows.
*/
SELECT Name
FROM Employees
WHERE Department = 'IT'

UNION ALL

SELECT Name
FROM Employees
WHERE Department = 'IT';


/*
5. CASE - Categorize employees based on salary.
*/
SELECT
    Name,
    Department,
    Salary,
    CASE
        WHEN Salary >= 45000 THEN 'Excellent'
        WHEN Salary >= 38000 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS SalaryStatus
FROM Employees;


/*
6. CASE in ORDER BY - Apply a custom department sorting order:
IT first, HR second, Finance third.
*/
SELECT
    Name,
    Department,
    Salary
FROM Employees
ORDER BY
    CASE
        WHEN Department = 'IT' THEN 1
        WHEN Department = 'HR' THEN 2
        WHEN Department = 'Finance' THEN 3
    END;


/*
7. CASE with COUNT - Count the number of employees in the IT department.
*/
SELECT
    COUNT(
        CASE
            WHEN Department = 'IT' THEN 1
        END
    ) AS ITEmployeeCount
FROM Employees;
