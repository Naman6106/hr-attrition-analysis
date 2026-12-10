-- 04_views.sql (run as HR_USER)

-- Row-level view for Power BI. Slicers for department and gender need row-level data,
-- so the dashboard connects to this and calculates rates itself.
CREATE OR REPLACE VIEW v_employees_bi AS
SELECT employee_number, department, job_role, gender, age,
       monthly_income, years_at_company, over_time,
       attrition, attrition_flag, tenure_band, salary_band, income_outlier
FROM employees;

-- Summary views (same logic as Q1-Q3 in 03_queries.sql)
CREATE OR REPLACE VIEW v_attrition_by_department AS
SELECT department, COUNT(*) AS total_employees, SUM(attrition_flag) AS left_count,
       ROUND(100 * SUM(attrition_flag) / COUNT(*), 2) AS attrition_rate_pct
FROM employees GROUP BY department;

CREATE OR REPLACE VIEW v_attrition_by_tenure AS
SELECT tenure_band, COUNT(*) AS total_employees, SUM(attrition_flag) AS left_count,
       ROUND(100 * SUM(attrition_flag) / COUNT(*), 2) AS attrition_rate_pct
FROM employees GROUP BY tenure_band;

CREATE OR REPLACE VIEW v_attrition_by_salary AS
SELECT salary_band, COUNT(*) AS total_employees, SUM(attrition_flag) AS left_count,
       ROUND(100 * SUM(attrition_flag) / COUNT(*), 2) AS attrition_rate_pct
FROM employees GROUP BY salary_band;