USE employee;

-- QUESTION 1: DISTINCT VALUES
-- Retrieve unique salary values from the Employees table
SELECT DISTINCT salary FROM Employees;


-- QUESTION 2: ALIAS (AS)
-- Provide temporary alternative names for age and salary columns.
SELECT age AS Employee_Age,       -- Alias for age column
       salary AS Employee_Salary -- Alias for salary column
FROM Employees;                -- Retrieve data from Employees table


-- QUESTION 3(a): WHERE AND OPERATORS
-- Retrieve employees who satisfy BOTH conditions:
-- 1. Salary must be greater than 50000.
-- 2. Hire date must be before 1 January 2016.
SELECT * FROM Employees WHERE salary > 50000 AND hire_date < '2016-01-01';


-- QUESTION 3(b): UPDATE MISSING DESIGNATION
-- Update the designation of employees whose designation is NULL.
UPDATE Employees
SET designation = 'Data Scientist' WHERE designation IS NULL;

-- Display employees whose designation is now Data Scientist.
SELECT *
FROM Employees
WHERE designation = 'Data Scientist';


-- QUESTION 4.1: ORDER BY
-- Sort employees using two columns: 
SELECT *
FROM Employees
ORDER BY
    department_id ASC,
    salary DESC;
    
    
-- QUESTION 4.3: AGGREGATE FUNCTIONS
-- 4.3(a) Calculate the sum of all salaries in the Finance department.
SELECT SUM(Employees.salary) AS Total_Finance_Salary
FROM Employees
INNER JOIN Departments
ON Employees.department_id = Departments.department_id
WHERE Departments.department_name = 'Finance';


-- 4.3(b) Find the minimum age among all employees.
SELECT MIN(age) AS Minimum_Age FROM Employees;


-- QUESTION 4.4: GROUP BY
-- 4.4(a) List the maximum salary for each location.
SELECT
    Location.location,
    MAX(Employees.salary) AS Maximum_Salary
FROM Employees
INNER JOIN Location
ON Employees.location_id = Location.location_id
GROUP BY Location.location;


-- 4.4(b) Calculate the average salary for each designation
-- containing the word 'Analyst'.
SELECT designation, AVG(salary) AS Average_Salary
FROM Employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation;


-- QUESTION 4.5: HAVING
-- 4.5(a) Find departments with less than 3 employees.
SELECT
    Departments.department_name,
    COUNT(Employees.employee_id) AS Total_Employees
FROM Departments
LEFT JOIN Employees
ON Departments.department_id = Employees.department_id
GROUP BY
    Departments.department_id,
    Departments.department_name
HAVING COUNT(Employees.employee_id) < 3;


-- 4.5(b) Find locations with female employees
SELECT Location.location, AVG(Employees.age) AS Average_Age
FROM Employees
INNER JOIN Location
ON Employees.location_id = Location.location_id
WHERE Employees.gender = 'F'
GROUP BY Location.location
HAVING AVG(Employees.age) < 30;


-- QUESTION 5: JOINS
-- 5.1 INNER JOIN
-- List employee names, their designations and department names
-- where employees are assigned to a department.
SELECT
    Employees.employee_name,
    Employees.designation,
    Departments.department_name
FROM Employees
INNER JOIN Departments
ON Employees.department_id = Departments.department_id;


-- 5.2 LEFT JOIN
-- List all departments along with the total number of employees.
SELECT
    Departments.department_name,
    COUNT(Employees.employee_id) AS Total_Employees
FROM Departments
LEFT JOIN Employees
ON Departments.department_id = Employees.department_id
GROUP BY
    Departments.department_id,
    Departments.department_name;


-- 5.3 RIGHT JOIN
-- Display all locations along with employee names assigned to them.
SELECT
    Location.location,
    Employees.employee_name
FROM Employees
RIGHT JOIN Location
ON Employees.location_id = Location.location_id;

