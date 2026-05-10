-- Task 9 (AdventureWorks, PostgreSQL)
-- Correlation between employee pay rate and age, gender, marital status.
--
-- We use each employee's latest pay record from EmployeePayHistory.
-- Age is measured at that latest rate change date.

WITH latest_pay AS (
    SELECT
        eph."BusinessEntityID",
        eph."Rate"::numeric AS rate,
        eph."RateChangeDate"::date AS rate_change_date,
        ROW_NUMBER() OVER (
            PARTITION BY eph."BusinessEntityID"
            ORDER BY eph."RateChangeDate" DESC
        ) AS rn
    FROM "HumanResources"."EmployeePayHistory" eph
),
employee_snapshot AS (
    SELECT
        e."BusinessEntityID",
        lp.rate,
        e."Gender",
        e."MaritalStatus",
        EXTRACT(YEAR FROM age(lp.rate_change_date, e."BirthDate"))::numeric AS age_years
    FROM "HumanResources"."Employee" e
    JOIN latest_pay lp
        ON lp."BusinessEntityID" = e."BusinessEntityID"
       AND lp.rn = 1
)
SELECT
    ROUND(CORR(rate::double precision, age_years::double precision)::numeric, 6) AS corr_rate_age
FROM employee_snapshot;

-- Grouped pay profile by gender + marital status.
WITH latest_pay AS (
    SELECT
        eph."BusinessEntityID",
        eph."Rate"::numeric AS rate,
        ROW_NUMBER() OVER (
            PARTITION BY eph."BusinessEntityID"
            ORDER BY eph."RateChangeDate" DESC
        ) AS rn
    FROM "HumanResources"."EmployeePayHistory" eph
),
employee_snapshot AS (
    SELECT
        e."BusinessEntityID",
        lp.rate,
        e."Gender",
        e."MaritalStatus"
    FROM "HumanResources"."Employee" e
    JOIN latest_pay lp
        ON lp."BusinessEntityID" = e."BusinessEntityID"
       AND lp.rn = 1
)
SELECT
    "Gender",
    "MaritalStatus",
    COUNT(*) AS employee_count,
    ROUND(AVG(rate), 4) AS avg_rate,
    ROUND(percentile_cont(0.5) WITHIN GROUP (ORDER BY rate)::numeric, 4) AS median_rate
FROM employee_snapshot
GROUP BY "Gender", "MaritalStatus"
ORDER BY "Gender", "MaritalStatus";

-- Point-biserial style correlations for binary attributes.
WITH latest_pay AS (
    SELECT
        eph."BusinessEntityID",
        eph."Rate"::numeric AS rate,
        ROW_NUMBER() OVER (
            PARTITION BY eph."BusinessEntityID"
            ORDER BY eph."RateChangeDate" DESC
        ) AS rn
    FROM "HumanResources"."EmployeePayHistory" eph
),
employee_snapshot AS (
    SELECT
        lp.rate,
        CASE WHEN e."Gender" = 'F' THEN 1 ELSE 0 END::numeric AS is_female,
        CASE WHEN e."MaritalStatus" = 'M' THEN 1 ELSE 0 END::numeric AS is_married
    FROM "HumanResources"."Employee" e
    JOIN latest_pay lp
        ON lp."BusinessEntityID" = e."BusinessEntityID"
       AND lp.rn = 1
)
SELECT
    ROUND(CORR(rate::double precision, is_female::double precision)::numeric, 6) AS corr_rate_is_female,
    ROUND(CORR(rate::double precision, is_married::double precision)::numeric, 6) AS corr_rate_is_married
FROM employee_snapshot;

