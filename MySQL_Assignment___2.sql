USE employee;
SELECT * FROM employees;
USE employee;

-- Question 1: DISTINCT VALUES

SELECT DISTINCT salary
FROM employees;
-- Question 2: ALIAS (AS)

SELECT age AS Employee_Age,
       salary AS Employee_Salary
FROM employees;
-- Question 3(a): WHERE Clause & Operators

SELECT *
FROM employees
WHERE salary > 50000
AND hire_date < '2016-01-01';
-- Question 3(b): Find Missing Designation

SELECT *
FROM employees
WHERE designation IS NULL;
-- Update Missing Designation

UPDATE employees
SET designation = 'Data Scientist'
WHERE employee_id = 5004
AND designation IS NULL;

-- Verify Updated Data

SELECT *
FROM employees
WHERE employee_id = 5004;
-- Question 4: ORDER BY

SELECT *
FROM employees
ORDER BY department_id ASC, salary DESC;
-- Question 5: LIMIT

SELECT *
FROM employees
WHERE YEAR(hire_date) = 2018
ORDER BY hire_date ASC
LIMIT 5;
-- Question 6(a): Total Salary in Finance Department

SELECT SUM(salary) AS Total_Salary
FROM employees
WHERE department_id = 7;
-- Question 6(b): Minimum Employee Age

SELECT MIN(age) AS Minimum_Age
FROM employees;
-- Question 7(a): Maximum Salary for Each Location

SELECT location_id,
       MAX(salary) AS Maximum_Salary
FROM employees
GROUP BY location_id;
-- Question 7(b): Average Salary for Analyst Designations

SELECT designation,
       AVG(salary) AS Average_Salary
FROM employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation;
-- Question 8(a): Departments with Less Than 3 Employees

SELECT department_id,
       COUNT(*) AS Total_Employees
FROM employees
GROUP BY department_id
HAVING COUNT(*) < 3;
-- Question 8(b): Female Employees Average Age Below 30

SELECT location_id,
       AVG(age) AS Average_Age
FROM employees
WHERE gender = 'F'
GROUP BY location_id
HAVING AVG(age) < 30;
-- Question 9: INNER JOIN

SELECT e.employee_name,
       e.designation,
       d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;
-- Question 10: LEFT JOIN

SELECT d.department_name,
       COUNT(e.employee_id) AS Total_Employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;
-- Question 11: RIGHT JOIN

SELECT l.location,
       e.employee_name
FROM employees e
RIGHT JOIN location l
ON e.location_id = l.location_id;
-- Question 12: CROSS JOIN

SELECT d.department_name,
       l.location
FROM departments d
CROSS JOIN location l;
-- Question 13: SELF JOIN

SELECT e1.employee_name AS Employee_1,
       e2.employee_name AS Employee_2,
       e1.department_id
FROM employees e1
INNER JOIN employees e2
ON e1.department_id = e2.department_id
AND e1.employee_id < e2.employee_id;
-- Question 14: RANK()

SELECT employee_id,
       employee_name,
       salary,
       RANK() OVER (ORDER BY salary DESC) AS Salary_Rank
FROM employees;
-- Question 15: DENSE_RANK()

SELECT employee_id,
       employee_name,
       department_id,
       salary,
       DENSE_RANK() OVER (
           PARTITION BY department_id
           ORDER BY salary DESC
       ) AS Department_Rank
FROM employees;
-- Question 16: Running Total Salary by Department

SELECT employee_id,
       employee_name,
       department_id,
       salary,
       SUM(salary) OVER (
           PARTITION BY department_id
           ORDER BY employee_id
           ROWS BETWEEN UNBOUNDED PRECEDING
           AND CURRENT ROW
       ) AS Running_Total_Salary
FROM employees;