-- Task 2 (world, PostgreSQL)
-- Population per square mile by country + min/max/median using CTE.

WITH density AS (
    SELECT
        code,
        name,
        population::numeric
            / NULLIF(surface_area::numeric * 0.3861021585424458, 0)
            AS population_per_sq_mile
    FROM country
    WHERE surface_area > 0
)
SELECT
    metric,
    ROUND(value::numeric, 6) AS value
FROM (
    SELECT 'Minimum'::text AS metric, MIN(population_per_sq_mile) AS value
    FROM density
    UNION ALL
    SELECT 'Maximum', MAX(population_per_sq_mile)
    FROM density
    UNION ALL
    SELECT 'Median', percentile_cont(0.5) WITHIN GROUP (ORDER BY population_per_sq_mile)
    FROM density
) s
ORDER BY
    CASE metric
        WHEN 'Minimum' THEN 1
        WHEN 'Maximum' THEN 2
        WHEN 'Median' THEN 3
    END;

