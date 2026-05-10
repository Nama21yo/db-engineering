-- Task 6 (AdventureWorks, PostgreSQL)
-- Date where USD->CAD rate changed the most versus previous available date.

WITH usd_cad AS (
    SELECT
        "CurrencyRateDate"::date AS rate_date,
        "AverageRate"::numeric AS average_rate
    FROM "Sales"."CurrencyRate"
    WHERE "FromCurrencyCode" = 'USD'
      AND "ToCurrencyCode" = 'CAD'
),
deltas AS (
    SELECT
        rate_date,
        average_rate,
        LAG(average_rate) OVER (ORDER BY rate_date) AS prev_rate
    FROM usd_cad
)
SELECT
    rate_date,
    average_rate,
    prev_rate,
    ROUND((average_rate - prev_rate)::numeric, 6) AS abs_change,
    ROUND((ABS(average_rate - prev_rate) / NULLIF(prev_rate, 0) * 100)::numeric, 4) AS pct_change
FROM deltas
WHERE prev_rate IS NOT NULL
ORDER BY ABS(average_rate - prev_rate) DESC, rate_date
LIMIT 1;

