-- 03_queries.sql  (run as HR_USER)
-- Attrition rate = employees who left / total employees, as a percentage.
-- AVG(attrition_flag) would work too, but SUM/COUNT is easier to explain by hand.

-- Q1. Attrition by department
SELECT department,
       COUNT(*)                                   AS total_employees,
       SUM(attrition_flag)                        AS left_count,
       ROUND(100 * SUM(attrition_flag) / COUNT(*), 2) AS attrition_rate_pct
FROM employees
GROUP BY department
ORDER BY attrition_rate_pct DESC;

-- Q2. Attrition by tenure band (ordered by tenure, not alphabetically)
SELECT tenure_band,
       COUNT(*)                                   AS total_employees,
       SUM(attrition_flag)                        AS left_count,
       ROUND(100 * SUM(attrition_flag) / COUNT(*), 2) AS attrition_rate_pct
FROM employees
GROUP BY tenure_band
ORDER BY MIN(years_at_company);

-- Q3. Attrition by salary band (ordered by income)
SELECT salary_band,
       COUNT(*)                                   AS total_employees,
       SUM(attrition_flag)                        AS left_count,
       ROUND(100 * SUM(attrition_flag) / COUNT(*), 2) AS attrition_rate_pct
FROM employees
GROUP BY salary_band
ORDER BY MIN(monthly_income);

-- Q4. Attrition by gender
SELECT gender,
       COUNT(*)                                   AS total_employees,
       SUM(attrition_flag)                        AS left_count,
       ROUND(100 * SUM(attrition_flag) / COUNT(*), 2) AS attrition_rate_pct
FROM employees
GROUP BY gender;

-- Test-case checks required by the sheet
-- T1. Single-employee departments (expect 0 rows)
SELECT department, COUNT(*) AS n
FROM employees
GROUP BY department
HAVING COUNT(*) = 1;

-- T2. Missing tenure (expect 0)
SELECT COUNT(*) AS missing_tenure
FROM employees
WHERE years_at_company IS NULL;

-- T3. Salary outliers flagged (expect 114)
SELECT COUNT(*) AS outliers
FROM employees
WHERE income_outlier = 1;