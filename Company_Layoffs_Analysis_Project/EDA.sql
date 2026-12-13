-- EDA

SELECT *
FROM layoffs_staging2;

SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM layoffs_staging2;

SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC
;

SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC
;

SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY SUM(total_laid_off) DESC;

SELECT *
FROM layoffs_staging2
WHERE company = 'Amazon';

SELECT MIN(`date`), MAX(`date`)
FROM layoffs_staging2
;


SELECT industry, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY industry
ORDER BY SUM(total_laid_off) DESC;

SELECT country, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY country
ORDER BY SUM(total_laid_off) DESC;


SELECT `date`, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY `date`
ORDER BY 1 DESC;


SELECT `date`, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY `date`
ORDER BY 1 DESC;

SELECT YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY 1 DESC;


SELECT stage, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY stage
ORDER BY 1 DESC;


SELECT stage, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY stage
ORDER BY 2 DESC;

SELECT SUBSTRING(`date`, 1, 7) AS `MONTH`, SUM(total_laid_off)
FROM layoffs_staging2
WHERE SUBSTRING(`date`, 1, 7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC
;


SELECT SUBSTRING(`date`, 1, 7) AS `MONTH`, 
SUM(total_laid_off) OVER(PARTITION BY SUBSTRING(`date`, 1, 7) ORDER BY SUBSTRING(`date`, 1, 7) ASC) AS rolling_total
FROM layoffs_staging2
WHERE SUBSTRING(`date`, 1, 7) IS NOT NULL
GROUP BY `MONTH`
;


WITH Rolling_Total AS
(
SELECT SUBSTRING(`date`, 1, 7) AS `MONTH`, SUM(total_laid_off) AS total_off
FROM layoffs_staging2
WHERE SUBSTRING(`date`, 1, 7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC
)
SELECT `MONTH`, total_off, SUM(total_off) OVER(ORDER BY `MONTH`) AS rolling_total
FROM Rolling_Total
;


SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC
;

WITH top_companies AS
(SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC
LIMIT 25
)
SELECT company, total_laid_off, percentage_laid_off, `date`
FROM layoffs_staging2
WHERE company IN 
		(SELECT company 
		FROM top_companies)
ORDER BY company, `date`
;

SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC
LIMIT 25;

SELECT *
FROM layoffs_staging2;

SELECT company, total_laid_off, YEAR(`date`) AS `year`
FROM layoffs_staging2
WHERE total_laid_off IS NOT NULL
ORDER BY company, YEAR(`date`);

WITH years_comp AS
(
SELECT company, total_laid_off, YEAR(`date`) AS `year`
FROM layoffs_staging2
WHERE total_laid_off IS NOT NULL
ORDER BY company, YEAR(`date`)
)
SELECT company, `year`, SUM(total_laid_off) AS year_laid_off,
RANK() OVER(ORDER BY SUM(total_laid_off) DESC) AS rank_num,
DENSE_RANK() OVER(ORDER BY SUM(total_laid_off) DESC) AS dense_rank_num
FROM years_comp
GROUP BY company, `year`
;


SELECT company, YEAR(`date`) AS `year`, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
ORDER BY company DESC
;

SELECT company, YEAR(`date`) AS `year`, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
ORDER BY 3 DESC
;

WITH Company_Year(company, years, total_laid_off) AS
(
SELECT company, YEAR(`date`) AS `year`, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
)
SELECT *,
DENSE_RANK() OVER(PARTITION BY years ORDER BY total_laid_off DESC) AS dense_rank_num
FROM Company_Year
WHERE years IS NOT NULL
ORDER BY dense_rank_num ASC
;


WITH Company_Year(company, years, total_laid_off) AS
(
SELECT company, YEAR(`date`) AS `year`, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
),
Company_Year_Rank AS
(
SELECT *,
DENSE_RANK() OVER(PARTITION BY years ORDER BY total_laid_off DESC) AS dense_rank_num
FROM Company_Year
WHERE years IS NOT NULL
)
SELECT * 
FROM Company_Year_Rank
WHERE dense_rank_num <= 5
;




