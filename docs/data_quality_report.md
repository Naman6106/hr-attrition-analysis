# Data Quality Report

Dataset: IBM HR Attrition (1470 rows, 35 columns)
Cleaned file: data/clean/hr_attrition_clean.csv (1470 rows, 36 columns)

## 1. Checks and results (Python)

| Check                                           | Result                        |
| ----------------------------------------------- | ----------------------------- |
| Missing values                                  | 0 in all columns              |
| Duplicate rows                                  | 0                             |
| Single-employee departments                     | None (smallest is HR with 63) |
| Salary outliers (IQR method, upper limit 16581) | 114 employees flagged         |

## 2. How issues were handled

- Missing values / duplicates: none found, so no rows dropped or imputed.
- Salary outliers: flagged in a new column (IncomeOutlier), not deleted. They are real senior salaries, not data errors, and deleting them would change the attrition counts.
- Columns added: AttritionFlag, TenureBand, SalaryBand, IncomeOutlier (35 -> 36 columns after cleaning).

## 3. Test cases (Oracle SQL)

| Test                           | Query                | Expected | Actual  |
| ------------------------------ | -------------------- | -------- | ------- |
| T1 Single-employee departments | T1 in 03_queries.sql | No rows  | No rows |
| T2 Missing tenure              | T2 in 03_queries.sql | 0        | 0       |
| T3 Salary outliers             | T3 in 03_queries.sql | 114      | 114     |

## 4. Reconciliation

Python, Oracle and Power BI give identical results:

- Overall: 1470 employees, 237 left, 16.12% attrition
- Department rates: HR 19.05%, R&D 13.84%, Sales 20.63%
- Tenure and salary band rates match across all three tools

## 5. Limitations

- Static snapshot: no dates, so attrition can't be analysed over time.
- Tenure is based on YearsAtCompany, and band edges (0-2, 3-5, 6-10, 11+) are my own choice.
- Salary bands use MonthlyIncome with fixed cut-offs (3000 / 6000 / 10000).

## 6. Evidence

- docs/dq_checks_cells2_3.png
- docs/dq_cell4_bands.png
- Oracle test-case screenshots: added in the screenshot batch (step D)
