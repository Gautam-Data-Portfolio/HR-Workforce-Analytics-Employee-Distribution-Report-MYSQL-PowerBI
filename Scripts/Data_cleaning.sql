-- ================================
-- DATA CLEANING & TRANSFORMATION
-- ================================

-- 1. Rename corrupted column name
ALTER TABLE human_resources
CHANGE COLUMN ï»¿id id VARCHAR(20);

-- 2. Standardize Birthdate format
SET sql_safe_updates = 0;

UPDATE human_resources
SET birthdate = 
CASE 
    WHEN birthdate LIKE '%/%' THEN STR_TO_DATE(birthdate, '%m/%d/%Y')
    WHEN birthdate LIKE '%-%' THEN STR_TO_DATE(birthdate, '%m-%d-%Y')
    ELSE NULL
END;

-- 3. Convert birthdate to DATE datatype
ALTER TABLE human_resources
MODIFY COLUMN birthdate DATE;

-- 4. Standardize Hire Date format
UPDATE human_resources
SET hire_date = 
CASE 
    WHEN hire_date LIKE '%/%' THEN STR_TO_DATE(hire_date, '%m/%d/%Y')
    WHEN hire_date LIKE '%-%' THEN STR_TO_DATE(hire_date, '%m-%d-%Y')
    ELSE NULL
END;

-- 5. Convert hire_date to DATE datatype
ALTER TABLE human_resources
MODIFY COLUMN hire_date DATE;

-- 6. Clean and convert termination date
UPDATE human_resources
SET termdate = DATE(STR_TO_DATE(termdate, '%Y-%m-%d %H:%i:%s UTC'))
WHERE termdate IS NOT NULL AND termdate != '';

-- Replace empty termination dates with NULL
UPDATE human_resources
SET termdate = NULL
WHERE termdate = '';

-- Convert termdate to DATE datatype
ALTER TABLE human_resources
MODIFY COLUMN termdate DATE;

-- 7. Add Age Column
ALTER TABLE human_resources
ADD COLUMN age INT AFTER birthdate;

UPDATE human_resources
SET age = TIMESTAMPDIFF(YEAR, birthdate, CURDATE());

-- 8. Check invalid age values
SELECT COUNT(*) AS invalid_age_count
FROM human_resources
WHERE age < 0;
