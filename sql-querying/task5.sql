-- Task 5 (AdventureWorks, PostgreSQL)
-- Employees per department on 1999-05-01 from EmployeeDepartmentHistory.
-- Includes departments with zero active employees.

WITH active_assignments AS (
    SELECT
        edh."DepartmentID",
        COUNT(*) AS active_count
    FROM "HumanResources"."EmployeeDepartmentHistory" edh
    WHERE edh."StartDate" <= DATE '1999-05-01'
      AND (edh."EndDate" IS NULL OR edh."EndDate" >= DATE '1999-05-01')
    GROUP BY edh."DepartmentID"
)
SELECT
    d."DepartmentID",
    d."Name" AS department_name,
    COALESCE(a.active_count, 0) AS employees_on_1999_05_01
FROM "HumanResources"."Department" d
LEFT JOIN active_assignments a
    ON a."DepartmentID" = d."DepartmentID"
ORDER BY d."DepartmentID";

