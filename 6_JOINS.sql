-- JOINS

SELECT *
FROM employee_demographics
;


SELECT *
FROM employee_salary
;

-- inner join
#by default JOIN means INNER JOIN
SELECT *
FROM employee_demographics
INNER JOIN employee_salary
	ON employee_id = employee_id
;

SELECT *
FROM employee_demographics
INNER JOIN employee_salary
	ON employee_id = employee_id
;

SELECT *
FROM employee_demographics
INNER JOIN employee_salary
	ON employee_demographics.employee_id = employee_salary.employee_id
;


SELECT employee_id, age, occupation
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
;


SELECT dem.employee_id, age, occupation
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
;


-- OUTER JOIN (left join, right join)
# left join: everything from the left table (even when there is no common value with right table) and then join. For right join it is vice-versa


SELECT *
FROM employee_demographics AS dem
LEFT OUTER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
;
#Left table did not have id 2

SELECT *
FROM employee_demographics AS dem
RIGHT OUTER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
;
#Takes everything from right table, and then have null if there is any id which is not there in the left table


-- SELF JOIN
#Ties the table to itself

SELECT *
FROM employee_salary
;

#Imagine Secret Santa selection
SELECT *
FROM employee_salary AS emp1
INNER JOIN employee_salary AS emp2
	ON emp1.employee_id = emp2.employee_id
;


SELECT emp1.employee_id AS emp_santa,
emp1.first_name AS first_name_santa,
emp1.last_name AS last_name_santa,
emp2.employee_id AS emp_name,
emp2.first_name AS first_name_emp,
emp2.last_name AS last_name_emp
FROM employee_salary AS emp1
INNER JOIN employee_salary AS emp2
	ON emp1.employee_id + 1 = emp2.employee_id
;


-- Joining multiple tables together
SELECT *
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
;

SELECT *
FROM parks_departments
;


SELECT *
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
INNER JOIN parks_departments AS pd
	ON sal.dept_id = pd.department_id
;