-- Temporary Tables
#Tables only visible to the session currently working
#Storing int resutls for complex queries, or manipulate data before insert into permanent table

#2 Ways: 1st is not popular, 2nd is normally what people use

CREATE TEMPORARY TABLE temp_table
(first_name varchar(50),
last_name varchar(50),
favourite_movie varchar(100)
);

SELECT *
FROM temp_table;

INSERT INTO temp_table
VALUES('Alex', 'Freberg', 'Lord of the Rings: The Two Towers')
;

SELECT *
FROM temp_table;



#2nd way

SELECT *
FROM employee_salary;

CREATE TEMPORARY TABLE salary_over_50k
SELECT *
FROM employee_salary
WHERE salary >= 50000
;

SELECT *
FROM salary_over_50k;
#Lasts for the entirety of the session. Can work if I use in a new window. But will not work if we end the session and start after that.
