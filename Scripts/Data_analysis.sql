-- ================================
-- HR DATA ANALYSIS & INSIGHTS
-- ================================

-- 1. Gender breakdown of active employees
SELECT gender, COUNT(*) AS emp_count
FROM human_resources
WHERE age >= 18 AND termdate IS NULL
GROUP BY gender;

-- 2. Race/Ethnicity breakdown
SELECT race, COUNT(*) AS emp_count
FROM human_resources
WHERE age >= 18 AND termdate IS NULL
GROUP BY race
ORDER BY emp_count DESC;

-- 3. Age distribution (youngest & oldest)
SELECT MIN(age) AS youngest,
       MAX(age) AS oldest
FROM human_resources
WHERE age >= 18 AND termdate IS NULL;

-- Age group distribution by gender
SELECT 
CASE 
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 45 THEN '36-45'
    WHEN age BETWEEN 46 AND 55 THEN '46-55'
    ELSE '55+'
END AS age_group,
gender,
COUNT(*) AS emp_count
FROM human_resources
WHERE age >= 18 AND termdate IS NULL
GROUP BY age_group, gender
ORDER BY age_group, gender DESC;

-- 4. Employees by location (HQ vs Remote)
SELECT location, COUNT(*) AS emp_count
FROM human_resources
WHERE age >= 18 AND termdate IS NULL
GROUP BY location
ORDER BY emp_count DESC;

-- 5. Average employment duration for terminated employees
SELECT ROUND(AVG(TIMESTAMPDIFF(YEAR, hire_date, termdate)), 0) AS avg_duration_years
FROM human_resources
WHERE termdate IS NOT NULL 
AND termdate <= CURDATE()
AND age >= 18;

-- 6. Gender distribution by department
SELECT department, gender, COUNT(*) AS emp_count
FROM human_resources
WHERE age >= 18 AND termdate IS NULL
GROUP BY department, gender
ORDER BY department;

-- 7. Job title distribution
SELECT jobtitle, COUNT(*) AS emp_count
FROM human_resources
WHERE age >= 18 AND termdate IS NULL
GROUP BY jobtitle
ORDER BY emp_count DESC;

-- 8. Department-wise turnover rate
SELECT department,
       total_count,
       terminated_count,
       terminated_count / total_count AS termination_rate
FROM (
    SELECT department,
           COUNT(*) AS total_count,
           SUM(CASE WHEN termdate IS NOT NULL AND termdate <= CURDATE() THEN 1 ELSE 0 END) AS terminated_count
    FROM human_resources
    WHERE age >= 18
    GROUP BY department
) r1
ORDER BY termination_rate DESC;

-- 9. Employees by state
SELECT location_state, COUNT(*) AS emp_count
FROM human_resources
WHERE age >= 18 AND termdate IS NULL
GROUP BY location_state
ORDER BY emp_count DESC;

-- 10. Employee count change over time (Hiring vs Termination)
SELECT year,
       hires,
       terminations,
       hires - terminations AS net_change,
       ROUND((hires - terminations) / hires * 100, 2) AS net_change_percent
FROM (
    SELECT YEAR(hire_date) AS year,
           COUNT(*) AS hires,
           SUM(CASE WHEN termdate IS NOT NULL AND termdate <= CURDATE() THEN 1 ELSE 0 END) AS terminations
    FROM human_resources
    WHERE age >= 18
    GROUP BY YEAR(hire_date)
) r1
ORDER BY year ASC;

-- 11. Average tenure by department
SELECT department,
       ROUND(AVG(TIMESTAMPDIFF(YEAR, hire_date, termdate)), 0) AS avg_tenure_years
FROM human_resources
WHERE termdate IS NOT NULL 
AND termdate <= CURDATE()
AND age >= 18
GROUP BY department;
