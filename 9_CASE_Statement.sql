-- CASE Statements
#Allows to put logic into SELECT statement like if else statements

SELECT *
FROM employee_demographics;

SELECT first_name, last_name, age,
CASE
	WHEN age <= 30 THEN 'Young'
    WHEN age BETWEEN 31 and 50 THEN 'Old'
    WHEN age >=50 THEN "On Death's Door"
END AS Age_Bracket
FROM employee_demographics
;

#Bonus and pay increase: who gets bonus, and how much bonus
SELECT *
FROM employee_salary
;

# Pay Increase and Bonus
-- < 50000 = 5%
-- > 50000 = 7%
-- Finance = 10%


#My attempt
SELECT first_name, last_name, salary, department_name,
CASE
	WHEN department_name = 'Finance' THEN salary*1.10
	WHEN salary < 50000 THEN salary*1.05
    WHEN salary > 50000 THEN salary*1.07
END AS new_salary
FROM employee_salary AS sal
INNER JOIN parks_departments as dpt
	ON sal.dept_id = dpt.department_id
;



SELECT first_name, last_name, salary,
CASE
	WHEN salary < 50000 THEN salary*1.05
    WHEN salary > 50000 THEN salary*1.07
END AS new_salary,
CASE
	WHEN dept_id =6 THEN salary*0.1
END AS Bonus
FROM employee_salary
;


SELECT first_name, last_name, salary, department_name,
CASE
	WHEN salary < 50000 THEN salary*1.05
    WHEN salary > 50000 THEN salary*1.07
END AS new_salary,
CASE
	WHEN department_name = 'Finance' THEN salary*0.1
END AS Bonus
FROM employee_salary AS sal
INNER JOIN parks_departments as dpt
	ON sal.dept_id = dpt.department_id
;