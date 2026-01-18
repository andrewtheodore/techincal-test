-- ============================================
-- SQL QUERIES FOR EMPLOYEE DATA PROCESSING
-- ============================================

-- Create table structure (for reference)
CREATE TABLE IF NOT EXISTS employees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(100) NOT NULL,
    join_date DATE NOT NULL,
    release_date DATE NULL,
    year_of_experience DECIMAL(3,1) NOT NULL,
    salary DECIMAL(10,2) NOT NULL
);

-- Insert initial data
INSERT INTO employees (name, position, join_date, release_date, year_of_experience, salary) VALUES
('Jacky', 'Solution Architect', '2018-07-25', '2022-07-25', 8, 150),
('John', 'Assistant Manager', '2016-02-02', '2021-02-02', 12, 155),
('Alano', 'Manager', '2010-11-09', NULL, 14, 175),
('Aaron', 'Engineer', '2021-08-16', '2022-08-16', 1, 80),
('Allen', 'Engineer', '2024-06-06', NULL, 4, 75),
('Peter', 'Team Leader', '2020-01-09', NULL, 3, 85);

-- ============================================
-- QUERY 1: Add new employee Albert
-- Position: Engineer, Join Date: 24 January 2024
-- Year of Experience: 2.5 years, Salary: $50
-- ============================================
INSERT INTO employees (name, position, join_date, release_date, year_of_experience, salary)
VALUES ('Albert', 'Engineer', '2024-01-24', NULL, 2.5, 50);

-- ============================================
-- QUERY 2: Update salary to $85 for all Engineers
-- ============================================
UPDATE employees
SET salary = 85
WHERE position = 'Engineer';

-- ============================================
-- QUERY 3: Calculate total salary expenditure in 2021
-- Employees active during 2021 (joined before or during 2021 AND not released before 2021)
-- ============================================
SELECT 
    SUM(salary) AS total_salary_expenditure_2021
FROM employees
WHERE join_date <= '2021-12-31'
AND (release_date IS NULL OR release_date >= '2021-01-01');

-- Alternative: If we need to count employees who were released IN 2021
SELECT 
    SUM(salary) AS total_salary_expenditure_released_in_2021
FROM employees
WHERE YEAR(release_date) = 2021;

-- ============================================
-- QUERY 4: Top 3 employees with most Years of Experience
-- ============================================
SELECT 
    name,
    position,
    year_of_experience,
    salary
FROM employees
ORDER BY year_of_experience DESC
LIMIT 3;

-- ============================================
-- QUERY 5: Subquery for Engineers with experience <= 3 years
-- ============================================
SELECT 
    name,
    position,
    join_date,
    year_of_experience,
    salary
FROM employees
WHERE position = 'Engineer'
AND year_of_experience IN (
    SELECT year_of_experience 
    FROM employees 
    WHERE year_of_experience <= 3
);

-- Alternative subquery using EXISTS
SELECT 
    e.name,
    e.position,
    e.join_date,
    e.year_of_experience,
    e.salary
FROM employees e
WHERE e.position = 'Engineer'
AND EXISTS (
    SELECT 1 
    FROM employees sub 
    WHERE sub.id = e.id 
    AND sub.year_of_experience <= 3
);

-- Simpler version (without subquery, same result)
SELECT 
    name,
    position,
    join_date,
    year_of_experience,
    salary
FROM employees
WHERE position = 'Engineer'
AND year_of_experience <= 3;
