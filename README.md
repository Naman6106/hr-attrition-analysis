# Employee Attrition Analysis

# HR Attrition Analysis

2nd-year B.Tech Data Analyst project (ABES Engineering College), topic #10: Employee Attrition Analysis.

Analyses the IBM HR attrition dataset (1470 employees) using Python, Oracle SQL and Power BI to find who leaves and why.

## Key Results

- 1470 employees, 237 left, overall attrition 16.12%
- First 2 years of tenure: 29.82% attrition vs 8.13% for 11+ years
- Low salary band: 28.61% vs 8.90% for High
- Sales (20.63%) and HR (19.05%) lose more than R&D (13.84%); drill-down shows Sales Representatives highest

Full insights: [docs/insights_summary.md](docs/insights_summary.md)

## Tools

Python (pandas, notebook), Oracle XE 21c + SQL Developer, Power BI Desktop

## How to Run

1. **Python:** open `notebooks/01_cleaning_eda.ipynb` and run all cells. It writes `data/clean/hr_attrition_clean.csv`.
2. **Oracle SQL:** run the scripts in `sql/` in this order:
   1. `00_create_user.sql` (run as SYSTEM; replace `<your_password>` with your own)
   2. `01_ddl.sql` (creates the EMPLOYEES table)
   3. `02_load.sql` (load the clean CSV and run the checks)
   4. `03_queries.sql` (attrition queries and test cases)
   5. `04_views.sql` (views used by Power BI)
3. **Power BI:** open `dashboard/hr_attrition_dashboard.pbix`. It has slicers for Department and Gender and a Department > JobRole drill-down.

## Folder Structure

```
hr-attrition-analysis/
├── data/raw/             original IBM dataset
├── data/clean/           cleaned dataset
├── notebooks/            cleaning + EDA notebook
├── sql/                  Oracle scripts (user, DDL, load, queries, views)
├── dashboard/            Power BI file
├── docs/                 problem statement, ER diagram, data-quality report, insights, screenshots
└── README.md
```

## Documents

- [Problem statement and KPIs](docs/problem_statement_kpis.md)
- [ER diagram](docs/er_diagram.png)
- [Data-quality report](docs/data_quality_report.md)
- [Insights summary](docs/insights_summary.md)
