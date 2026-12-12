# Insights Summary: Employee Attrition Analysis

Overall: 1,470 employees, 237 left, attrition rate 16.12%.
Attrition rate = employees who left / total employees. Every number below was
cross-checked in Python, Oracle SQL and Power BI.

## Insight 1: New joiners leave the most
Chart: "Attrition Rate by TenureBand" (Power BI dashboard)
- 0-2 yrs: 29.82% | 3-5 yrs: 13.82% | 6-10 yrs: 12.28% | 11+ yrs: 8.13%
- Employees in their first two years leave at about 3.7 times the rate of
  employees with 11+ years.
- Suggestion: focus retention effort on onboarding and the first two years.

## Insight 2: Lower salary means higher attrition
Chart: "Attrition Rate by SalaryBand"
- Low: 28.61% | Mid: 12.72% | Upper-Mid: 12.00% | High: 8.90%
- The Low band (monthly income up to 3000) loses about 3.2 times as many
  people as the High band (above 10000).
- Suggestion: review pay for the Low band first.

## Insight 3: Sales and HR lose more people than R&D
Chart: "Attrition Rate by Department"
- Sales: 20.63% | Human Resources: 19.05% | Research & Development: 13.84%
- Sales has the highest rate and the highest count of leavers in a large
  team (92 of 446).
- Drill-down: inside Sales, Sales Representatives have the highest attrition
  (about 40%).

## Limits of this analysis
- These are patterns, not proof of cause. Tenure, salary and job role overlap,
  so a young, low-paid new joiner may fall into all three groups at once.
- The HR department is small (63 employees), so its rate moves a lot with a
  few people.