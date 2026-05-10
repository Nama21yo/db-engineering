-- Task 4 (world, PostgreSQL)
-- Simple language life expectancy and a more correct population-weighted approach.

-- 1) Simple approach: plain average of country life expectancy where language appears.
SELECT
    cl.language,
    ROUND(AVG(c.life_expectancy)::numeric, 4) AS simple_avg_life_expectancy,
    COUNT(*) AS countries_count
FROM country_language cl
JOIN country c
    ON c.code = cl.country_code
WHERE c.life_expectancy IS NOT NULL
GROUP BY cl.language
ORDER BY simple_avg_life_expectancy DESC, cl.language;

-- 2) More correct approach with available data:
--    weighted average by estimated number of speakers in each country
--    estimated_speakers = country.population * language.percentage / 100
WITH lang_speakers AS (
    SELECT
        cl.language,
        c.life_expectancy::numeric AS life_expectancy,
        (c.population::numeric * cl.percentage::numeric / 100.0) AS estimated_speakers
    FROM country_language cl
    JOIN country c
        ON c.code = cl.country_code
    WHERE c.life_expectancy IS NOT NULL
      AND c.population > 0
      AND cl.percentage > 0
)
SELECT
    language,
    ROUND(
        (SUM(life_expectancy * estimated_speakers) / NULLIF(SUM(estimated_speakers), 0))::numeric,
        4
    ) AS weighted_avg_life_expectancy,
    ROUND(SUM(estimated_speakers)::numeric, 0) AS estimated_speakers
FROM lang_speakers
GROUP BY language
ORDER BY weighted_avg_life_expectancy DESC, language;

