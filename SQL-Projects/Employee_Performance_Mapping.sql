-- Database Creation
CREATE DATABASE IF NOT EXISTS employee;
USE employee;

-- Table structure of Employee records
desc emp_record_table;
-- Data retrieval from emp_record_table
Select * from emp_record_table;

-- Table structure of Data Science Team
desc data_science_team;
-- Data retrieval from Data Science Team
Select * from data_science_team;

-- Table structure of Projects
desc proj_table;
-- Data retrieval from proj_table
Select * from proj_table;

-- Fetching specific employee details and department information from the employee record table
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT AS DEPARTMENT
FROM emp_record_table;

-- Fetching specific employee details and department information from the employee record table when the Employee Rating is less than 2
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT AS DEPARTMENT, EMP_RATING
FROM emp_record_table
WHERE EMP_RATING < 2;

-- Fetching specific employee details and department information from the employee record table when the Employee Rating is between 2 and 4
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT AS DEPARTMENT, EMP_RATING
FROM emp_record_table
WHERE EMP_RATING BETWEEN 2 AND 4;

-- Fetching specific employee details and department information from the employee record table when the Employee Rating greater than 4
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT AS DEPARTMENT, EMP_RATING
FROM emp_record_table
WHERE EMP_RATING > 4;

-- Retrieving employee details (ID, first name, role, and department) for employees holding leadership positions (Manager, President, or CEO)
SELECT EMP_ID, FIRST_NAME, ROLE, DEPT AS DEPARTMENT 
FROM emp_record_table
WHERE ROLE IN ('MANAGER', 'PRESIDENT', 'CEO');

-- Listing out employee details by including EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPARTMENT, and EMP_RATING, which are grouped by department. 
-- The respective employee rating along with the max emp rating for the department is also included
SELECT EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPT AS DEPARTMENT, EMP_RATING,
MAX(EMP_RATING) OVER (PARTITION BY DEPT) AS MAX_DEPT_RATING
FROM emp_record_table
ORDER BY DEPT, EMP_ID;

-- Ranking of each employee based on their years of experience 
SELECT EMP_ID, FIRST_NAME, LAST_NAME, ROLE, EXP,
RANK() OVER (ORDER BY EXP DESC) AS EXP_RANK,
DENSE_RANK() OVER (ORDER BY EXP DESC) AS EXP_DENSE_RANK
FROM emp_record_table
ORDER BY EXP_RANK, EMP_ID;

-- Creation of View that displays employees in various countries whose salary is more than six thousand
CREATE OR REPLACE VIEW vw_employees_salary_above_6000 AS
SELECT EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPT AS DEPARTMENT, COUNTRY,
CONTINENT, SALARY
FROM emp_record_table
WHERE SALARY > 6000;

-- Creation of view that lists employees across different countries who earn a salary greater than 6000
CREATE OR REPLACE VIEW vw_high_earners_by_country AS
SELECT COUNTRY, EMP_ID, FIRST_NAME, LAST_NAME, ROLE, SALARY, EMP_RATING
FROM emp_record_table
WHERE SALARY > 6000;

-- Retrieving employee details of those earning more than 6000,
-- sorted by country and salary in descending order
SELECT * FROM vw_employees_salary_above_6000
ORDER BY COUNTRY, SALARY DESC;

-- Fetching high-earning employees across different countries,
-- displaying their details in ascending country order and descending salary order
SELECT * FROM vw_high_earners_by_country
ORDER BY COUNTRY, SALARY DESC;

-- Query to be optimised
SELECT * FROM emp_record_table
WHERE FIRST_NAME = 'Eric';

-- Before index
EXPLAIN
SELECT * FROM emp_record_table
WHERE FIRST_NAME = 'Eric';

-- Create the index
CREATE INDEX idx_emp_first_name
ON emp_record_table (FIRST_NAME(100));

-- Refresh statistics
ANALYZE TABLE emp_record_table;

-- After Index
EXPLAIN
SELECT * FROM emp_record_table
WHERE FIRST_NAME = 'Eric';

-- Average salary distribution based on the continent and country
SELECT CONTINENT, COUNTRY,
ROUND(AVG(SALARY), 2) AS AVG_SALARY
FROM emp_record_table
GROUP BY CONTINENT, COUNTRY
ORDER BY CONTINENT, COUNTRY;





