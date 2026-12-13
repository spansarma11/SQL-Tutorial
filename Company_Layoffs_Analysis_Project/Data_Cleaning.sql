-- Importing a CSV File and Creating a Table manually
#This is something I am doing because the Import Table Wizard failed and I was unable to correctly build the table

DROP TABLE layoffs;
CREATE TABLE layoffs (
	company varchar(255),
    location varchar(255),
    industry varchar(255),
    total_laid_off varchar(255),
    percentage_laid_off varchar(255),
    date varchar(255),
    stage varchar(255),
    country varchar(255),
    funds_raised_millions varchar(255)
    );
    
SET GLOBAL local_infile=1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';
LOAD DATA LOCAL INFILE '/Users/jhuma/Lahar_work/ML_study/MySQL_Study/Data_Cleaning/layoffs.csv'
INTO TABLE layoffs
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
    
    
SELECT COUNT(*) AS rows_num
FROM layoffs
;
    
    
SELECT *
FROM layoffs
WHERE total_laid_off REGEXP '^[0-9]+$';

UPDATE layoffs
SET total_laid_off = NULL
WHERE total_laid_off = 'NULL';


UPDATE layoffs
SET percentage_laid_off = NULL
WHERE percentage_laid_off = 'NULL';


UPDATE layoffs
SET funds_raised_millions = NULL
WHERE funds_raised_millions = 'NULL';

UPDATE layoffs
SET date = NULL
WHERE date = 'NULL';

UPDATE layoffs
SET stage = NULL
WHERE stage = 'NULL';

UPDATE layoffs
SET Industry = NULL
WHERE Industry = 'NULL';


ALTER TABLE layoffs
MODIFY COLUMN total_laid_off INT;


SELECT *
FROM layoffs;

ALTER TABLE layoffs
MODIFY COLUMN company varchar(255),
MODIFY COLUMN location varchar(255),
MODIFY COLUMN industry varchar(255),
MODIFY COLUMN total_laid_off INT,
MODIFY COLUMN percentage_laid_off DECIMAL(5,4),
MODIFY COLUMN stage varchar(255),
MODIFY COLUMN country varchar(255),
MODIFY COLUMN funds_raised_millions DECIMAL(12,4);


SELECT *
FROM layoffs;


ALTER TABLE layoffs
ADD COLUMN date_temp DATE;

UPDATE layoffs
SET date_temp = STR_TO_DATE(date, "%m/%d/%Y");

SELECT date, date_temp
FROM layoffs
LIMIT 50;

SELECT COUNT(*)
FROM layoffs
WHERE date IS NOT NULL
AND date_temp IS NULL;

ALTER TABLE layoffs
DROP COLUMN date;

ALTER TABLE layoffs
CHANGE COLUMN date_temp date DATE;

ALTER TABLE layoffs
MODIFY COLUMN date DATE AFTER percentage_laid_off;


SELECT *
FROM layoffs
WHERE stage is NULL;