-- Stored Procedures
#Save SQL Code can be reused, execute all code within the start procedure


SELECT *
FROM employee_salary;

SELECT *
FROM employee_salary
WHERE salary >= 50000;


#USE Parks_and_Recreation; Not necessary but helpful to specify sometimes
CREATE PROCEDURE large_salaries()
SELECT *
FROM employee_salary
WHERE salary >= 50000;


CALL large_salaries();
#Seems like this is just a print function that can be saved and reused

CREATE PROCEDURE large_salaries2()
SELECT *
FROM employee_salary
WHERE salary >= 50000;
SELECT *
FROM employee_salary
WHERE salary >= 10000;
#Does not work as intended as the first line of code create a start procedure and the second line executes a current running of code

DELIMITER $$
CREATE PROCEDURE large_salaries3()
BEGIN
	SELECT *
	FROM employee_salary
	WHERE salary >= 50000;
	SELECT *
	FROM employee_salary
	WHERE salary >= 10000;
END $$
DELIMITER ;

CALL large_salaries3();

#Also use DROP procedure IF EXISTS `new_procedure`; if necessary


#Parameters (inputs to the start procedure)
DELIMITER $$
CREATE PROCEDURE large_salaries4(p_emp_id INT)
BEGIN
	SELECT salary
	FROM employee_salary
    WHERE employee_id = p_emp_id
    ;
END $$
DELIMITER ;


CALL large_salaries4(8);