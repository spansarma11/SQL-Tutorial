-- Having vs Where

SELECT gender, AVG(age)
FROM employee_demographics
WHERE AVG(age) > 40
GROUP BY gender;



SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40
;

SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender
WHERE AVG(age) > 40
;

SELECT *
FROM employee_salary;


SELECT occupation, AVG(salary), count(salary)
FROM employee_salary
GROUP BY occupation;


SELECT occupation, AVG(salary)
FROM employee_salary
WHERE occupation LIKE '%manager%'
GROUP BY occupation
HAVING AVG(salary) > 75000
;

#What I can understand is WHERE works well with already existing columns, whereas, HAVING works with aggregating functions like AVG, MAX, MIN, COUNT
#WHERE needed to be before the GROUPBY, but HAVING is after because it needs the aggregation by the GROUPBY

