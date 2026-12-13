--- Triggers and Events
#When something is put into salary table, it is also stored in emp demographics

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

DELIMITER $$
CREATE TRIGGER employee_insert
	AFTER INSERT ON employee_salary
    FOR EACH ROW
BEGIN
	INSERT INTO employee_demographics (employee_id, first_name, last_name)
    VALUES (NEW.employee_id, NEW.first_name, NEW.last_name);
END $$
DELIMITER ;

INSERT INTO employee_salary(employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES(13, 'Jean-Ralphio', 'Saperstein', 'Entertainment 720 CEO', 1000000, NULL)
;



#EVENTS
#When Importing data
#Create an event that checks it every month/year and if it satisfies a certain condition (here age), it runs a trigger or delete them from the table

SELECT *
FROM employee_demographics
;

DELIMITER $$
CREATE EVENT delete_retiree
ON SCHEDULE EVERY 30 SECOND
DO
BEGIN
	DELETE
    FROM employee_demographics
    WHERE age >=60;
END $$
DELIMITER ;

SHOW VARIABLES LIKE 'event%';


