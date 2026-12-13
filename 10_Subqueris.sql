-- SUBQUERIES

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

#Query within another query
# Empl in the actual P&Rec dept (deptid 1)
# JOIN? Yes, but sometimes subqueries: querying off an original query/table


#Basically what this is doing is select everything from the employee demographics table where the employee id is in the table defined inside the
#brackets, which is basically a table of the employee ids from the employee salary table with dept id 1
SELECT *
FROM employee_demographics
WHERE employee_id IN 
				(SELECT employee_id
					FROM employee_salary
                    WHERE dept_id = 1
)
;


#The search in the second table can only be done in a single column (purpose of in) so, the following code does not work.
SELECT *
FROM employee_demographics
WHERE employee_id IN 
				(SELECT employee_id, dept_id
					FROM employee_salary
                    WHERE dept_id = 1
)
;


SELECT first_name, salary, AVG(salary)
FROM employee_salary
;
#Needs groupby

#Does not work as we want to compare whether someones salary is greater or less than the avg
#But this just gives the average salary of each distinct first_name and salary as a group.
SELECT first_name, salary, AVG(salary)
FROM employee_salary
GROUP BY first_name, salary
;

SELECT first_name, salary,
(SELECT AVG(salary)
FROM employee_salary) AS avg_sal
FROM employee_salary
;

SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(AGE)
FROM employee_demographics
GROUP BY gender
;

SELECT *
FROM (SELECT gender, AVG(age) AS avg_age, MAX(age) AS max_age, MIN(age) AS min_age, COUNT(AGE) AS cnt_age
FROM employee_demographics
GROUP BY gender)
;

SELECT *
FROM (SELECT gender, AVG(age) AS avg_age, MAX(age) AS max_age, MIN(age) AS min_age, COUNT(AGE) AS cnt_age
FROM employee_demographics
GROUP BY gender) as agg_table
;

SELECT AVG(`MAX(age)`), AVG(`MIN(age)`)
FROM (SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(AGE)
FROM employee_demographics
GROUP BY gender) AS new_table
;


SELECT AVG(avg_age), AVG(max_age), AVG(min_age), AVG(cnt_age)
FROM (SELECT gender, AVG(age) AS avg_age, MAX(age) AS max_age, MIN(age) AS min_age, COUNT(AGE) AS cnt_age
FROM employee_demographics
GROUP BY gender) AS new_table
;



SELECT gender, AVG(avg_age), AVG(max_age), AVG(min_age), AVG(cnt_age)
FROM (SELECT gender, AVG(age) AS avg_age, MAX(age) AS max_age, MIN(age) AS min_age, COUNT(AGE) AS cnt_age
FROM employee_demographics
GROUP BY gender) AS new_table
GROUP BY gender
;