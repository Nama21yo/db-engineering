# Task 9 - AdventureWorks

## SQL Dialect
PostgreSQL 16

## Relevant DDL (key fields)
- `"HumanResources"."Employee"("BusinessEntityID", "BirthDate", "Gender", "MaritalStatus", ...)`
- `"HumanResources"."EmployeePayHistory"("BusinessEntityID", "Rate", "RateChangeDate", ...)`

## Query File
- `task9.sql`

## Analysis
I used each employee's latest pay record (`ROW_NUMBER` over `RateChangeDate DESC`) and computed age at that latest rate-change date.  
The correlation between pay rate and age is `0.159193`, indicating a weak positive relationship: older employees tend to have somewhat higher rates, but age alone is not a strong predictor.

For categorical attributes, the point-biserial style correlations are small (`corr(rate, is_female)=0.054164`, `corr(rate, is_married)=-0.057791`), again suggesting weak association. Grouped summaries by gender and marital status show differences, but medians are close in most groups (for example, `14.0000` for both married and single men), so demographic variables explain only a small share of pay-rate variance in this dataset.

