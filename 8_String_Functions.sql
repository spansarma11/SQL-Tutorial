-- String Functions
#Built in function to work with strings

SELECT LENGTH('skyfall');

SELECT *
FROM employee_demographics
;

SELECT first_name, LENGTH(first_name)
FROM employee_demographics
ORDER BY 2
;

SELECT UPPER('sky');

SELECT LOWER('SKY');

SELECT first_name, UPPER(first_name)
FROM employee_demographics
;

SELECT TRIM('        sky              ');
SELECT LTRIM('        sky              ');
SELECT RTRIM('        sky              ');
SELECT ('        sky              ');

#Prints first 4 letters
SELECT first_name, LEFT(first_name, 4)
FROM employee_demographics
;

#Prints last 4 letters
SELECT first_name, RIGHT(first_name, 4)
FROM employee_demographics
;


#SUBSTRING specifies the position we want to show
SELECT first_name, LEFT(first_name, 4), 
RIGHT(first_name, 4), 
SUBSTRING(first_name, 3, 2),
birth_date,
SUBSTRING(birth_date, 6, 2) AS birth_month
FROM employee_demographics
;


#REPLACE replaces specific characters with some other character we want
SELECT first_name, REPLACE(first_name, 'a', 'z')
FROM employee_demographics
;


#LOCATE
SELECT LOCATE('x', 'Alexander');

SELECT first_name, LOCATE('An', first_name)
FROM employee_demographics
;

SELECT first_name, last_name,
CONCAT(first_name, ' ', last_name) AS full_name
FROM employee_demographics
;