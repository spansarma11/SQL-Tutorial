-- Group By

SELECT *
FROM employee_demographics;


SELECT first_name
FROM employee_demographics
GROUP BY gender;


SELECT gender
FROM employee_demographics
GROUP BY gender;


SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender;


SELECT occupation, salary
FROM employee_salary
GROUP BY occupation, salary;

SELECT gender, AVG(age), MAX(age), MIN(AGE), count(age)
FROM employee_demographics
GROUP BY gender;


-- ORDER BY
#Ascending order ASC, descending order DESC
SELECT *
FROM employee_demographics
ORDER BY first_name;

SELECT *
FROM employee_demographics
ORDER BY first_name ASC;

SELECT *
FROM employee_demographics
ORDER BY first_name DESC;

SELECT *
FROM employee_demographics
ORDER BY gender, age
;

SELECT *
FROM employee_demographics
ORDER BY gender, age DESC
;

SELECT *
FROM employee_demographics
ORDER BY age, gender
;

SELECT *
FROM employee_demographics
ORDER BY 5, 4
;
