-- 02_load.sql
-- Load method: SQL Developer > right-click EMPLOYEES > Import Data
--   Source: data/clean/hr_attrition_clean.csv (csv, delimiter ',', header = yes)
--   Column matching: by position (CSV column order = table column order)
-- Run as HR_USER on XEPDB1. Everything below is a verification of the load.

-- 1. Row count (expect 1470)
SELECT COUNT(*) AS total_rows FROM employees;

-- 2. Attrition split (expect No = 1233, Yes = 237)
SELECT attrition, COUNT(*) AS n FROM employees GROUP BY attrition;

-- 3. Tenure bands (expect 342 / 434 / 448 / 246)
SELECT tenure_band, COUNT(*) AS n FROM employees GROUP BY tenure_band;

-- 4. Salary bands (expect 395 / 519 / 275 / 281)
SELECT salary_band, COUNT(*) AS n FROM employees GROUP BY salary_band;

-- 5. Flag matches the text column (expect 0 rows)
SELECT COUNT(*) AS mismatches FROM employees
WHERE (attrition = 'Yes' AND attrition_flag <> 1)
   OR (attrition = 'No'  AND attrition_flag <> 0);