-- Task 1 (world, PostgreSQL)
-- Find Latin letters that do not appear in each position of 3-letter country code.

-- Missing first letter
WITH letters AS (
    SELECT chr(code) AS letter
    FROM generate_series(ascii('A'), ascii('Z')) AS g(code)
),
used AS (
    SELECT DISTINCT substring(code FROM 1 FOR 1) AS letter
    FROM country
)
SELECT l.letter AS missing_first_letter
FROM letters l
LEFT JOIN used u ON u.letter = l.letter
WHERE u.letter IS NULL
ORDER BY 1;

-- Missing second letter
WITH letters AS (
    SELECT chr(code) AS letter
    FROM generate_series(ascii('A'), ascii('Z')) AS g(code)
),
used AS (
    SELECT DISTINCT substring(code FROM 2 FOR 1) AS letter
    FROM country
)
SELECT l.letter AS missing_second_letter
FROM letters l
LEFT JOIN used u ON u.letter = l.letter
WHERE u.letter IS NULL
ORDER BY 1;

-- Missing third letter
WITH letters AS (
    SELECT chr(code) AS letter
    FROM generate_series(ascii('A'), ascii('Z')) AS g(code)
),
used AS (
    SELECT DISTINCT substring(code FROM 3 FOR 1) AS letter
    FROM country
)
SELECT l.letter AS missing_third_letter
FROM letters l
LEFT JOIN used u ON u.letter = l.letter
WHERE u.letter IS NULL
ORDER BY 1;

