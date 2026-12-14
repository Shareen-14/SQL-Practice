/*
Day 11 - SQL Server Built-in Functions
Topics: String Functions, Date Functions, Conversion Functions

Database: SQLPractice
Table used: Employees

String functions: LEN, UPPER, LOWER, SUBSTRING, TRIM, CONCAT, REPLACE
Date functions: GETDATE, YEAR, MONTH, DAY, DATEDIFF, DATEADD
Conversion functions: CAST, CONVERT, TRY_CAST, TRY_CONVERT
*/

-- =========================================================
-- 1. STRING FUNCTIONS
-- =========================================================

-- LEN(): Counts characters, excluding trailing spaces.
SELECT LEN('SQL Server   ') AS StringLength;
-- Expected result: 10

-- UPPER(): Converts text to uppercase.
SELECT UPPER(Name) AS UpperName
FROM Employees;

-- LOWER(): Converts text to lowercase.
SELECT LOWER(Name) AS LowerName
FROM Employees;

-- SUBSTRING(): Extracts part of a string.
-- Starts at position 4 and extracts 3 characters: 'elo'.
SELECT SUBSTRING('Developer', 4, 3) AS ExtractedText;

-- TRIM(): Removes leading and trailing spaces.
SELECT TRIM('  Rahul  ') AS TrimmedName;

-- CONCAT(): Combines multiple strings.
SELECT
    CONCAT(Name, ' works in ', Department) AS EmployeeDetails
FROM Employees;

-- REPLACE(): Replaces a specified part of a string.
SELECT REPLACE('Hello World', 'World', 'SQL') AS UpdatedText;


-- =========================================================
-- 2. DATE FUNCTIONS
-- =========================================================

-- GETDATE(): Returns the current date and time of SQL Server.
SELECT GETDATE() AS CurrentDateTime;

-- YEAR(): Extracts the year from a date.
SELECT YEAR('2026-12-14') AS YearValue;

-- MONTH(): Extracts the month number from a date.
SELECT MONTH('2026-08-21') AS MonthValue;

-- DAY(): Extracts the day of the month from a date.
SELECT DAY('2026-08-21') AS DayValue;

-- DATEDIFF(): Counts date boundaries between two dates.
SELECT DATEDIFF(DAY, '2026-12-01', '2026-12-14') AS DaysDifference;

-- DATEADD(): Adds an interval to a date.
SELECT DATEADD(DAY, 10, '2026-12-14') AS DateAfter10Days;

-- DATEADD() can subtract an interval using a negative number.
SELECT DATEADD(DAY, -5, '2026-12-14') AS DateBefore5Days;


-- =========================================================
-- 3. CONVERSION FUNCTIONS
-- =========================================================

-- CAST(): Converts a value to another data type.
SELECT CAST('2500' AS INT) AS ConvertedInteger;

-- CONVERT(): Converts a value; supports style codes for date formatting.
-- Style 103 formats a DATE value as dd/mm/yyyy.
SELECT CONVERT(VARCHAR(10), CAST('2026-12-14' AS DATE), 103) AS FormattedDate;

-- TRY_CAST(): Returns NULL when a supported conversion fails.
SELECT
    TRY_CAST('45000' AS INT) AS ValidConversion,
    TRY_CAST('ABC' AS INT) AS InvalidConversion;

-- TRY_CONVERT(): Like CONVERT(), but returns NULL when conversion fails.
SELECT
    TRY_CONVERT(INT, '4500') AS ValidConversion,
    TRY_CONVERT(INT, 'ABC') AS InvalidConversion;

-- TRY_CONVERT() with a date style code (103 = dd/mm/yyyy).
SELECT TRY_CONVERT(DATE, '14/12/2026', 103) AS ConvertedDate;


-- =========================================================
-- 4. PRACTICAL COMBINED EXAMPLES
-- =========================================================

-- Display employee names in uppercase and salaries as text.
SELECT
    UPPER(Name) AS EmployeeName,
    CAST(Salary AS VARCHAR(20)) AS SalaryText
FROM Employees;

-- Display each employee's name and department in one sentence.
SELECT
    CONCAT(Name, ' works in ', Department) AS EmployeeDetails
FROM Employees;

-- Display the current year for each employee.
SELECT
    Name,
    YEAR(GETDATE()) AS CurrentYear
FROM Employees;
