-- Task 3 (world, PostgreSQL)
-- 10 countries with the smallest share of population living in capital city.

WITH capital_share AS (
    SELECT
        c.code,
        c.name AS country_name,
        cap.name AS capital_name,
        c.population AS country_population,
        cap.population AS capital_population,
        (cap.population::numeric / NULLIF(c.population::numeric, 0)) * 100
            AS capital_population_pct
    FROM country c
    JOIN city cap
        ON cap.id = c.capital
    WHERE c.population > 0
)
SELECT
    country_name,
    capital_name,
    ROUND(capital_population_pct, 6) AS capital_population_pct
FROM capital_share
ORDER BY capital_population_pct ASC, country_name ASC
LIMIT 10;

