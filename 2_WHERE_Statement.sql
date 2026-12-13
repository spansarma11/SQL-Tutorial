SELECT *
FROM employee_salary
WHERE first_name = 'Leslie';

SELECT first_name, salary
FROM employee_salary
WHERE first_name = 'Leslie';

SELECT *
FROM employee_salary
WHERE salary > 50000;


SELECT *
FROM employee_demographics
WHERE gender = 'FEMALE';

SELECT *
FROM employee_demographics
WHERE gender != 'FEMALE';


SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01';

-- AND OR NOT -- Logical Operators

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'
AND gender = 'Male';

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'
OR gender = 'Male';

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'
OR NOT gender = 'Male';


SELECT *
FROM employee_demographics
WHERE (first_name = 'Leslie' AND age = 44)
OR age > 55;

-- LIKE Statement
SELECT *
FROM employee_demographics
WHERE first_name = 'Jerry';

SELECT *
FROM employee_demographics
WHERE first_name = 'Jer';

-- LIKE Statement
-- % (means anything) and _ (specific value)
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'Jer%';
#starts with Jer

SELECT *
FROM employee_demographics
WHERE first_name LIKE '%er%';
#has an er somewhere in between

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a%';
#Starts with a

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a__';
# Starts with a and has two characters after it

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a___%';
#starts with a, has three characters after that, and can have anything after those three characters

SELECT *
FROM employee_demographics
WHERE birth_date LIKE '1989%';
