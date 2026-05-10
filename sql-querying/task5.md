# Task 5 - AdventureWorks

## SQL Dialect
PostgreSQL 16

## Relevant DDL (key fields)
- `"HumanResources"."EmployeeDepartmentHistory"("BusinessEntityID", "DepartmentID", "StartDate", "EndDate", ...)`
- `"HumanResources"."Department"("DepartmentID", "Name", ...)`

## Query File
- `task5.sql`

## Answer
Employees employed in each department on `1999-05-01`:

All 16 departments have `0` employees active on that date in this dataset snapshot.

Validation note:
- The minimum `StartDate` in `"EmployeeDepartmentHistory"` is `2006-06-30`, so `1999-05-01` predates all recorded assignments.

