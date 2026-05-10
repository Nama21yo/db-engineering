# Task 4 - world

## SQL Dialect
PostgreSQL 16

## Relevant DDL (key fields)
- `public.country(code char(3), population int, life_expectancy real, ...)`
- `public.country_language(country_code char(3), language text, percentage real, ...)`

## Query File
- `task4.sql`

## Answer - Simple approach
Simple per-language average was computed as:
- For each `language`, average `country.life_expectancy` across all countries where the language appears.

This query returns one row per language (`457` languages in this dataset).

Example highest values (simple average):
- `Catalan`: `81.1500`
- `Ainu`: `80.7000`
- `Canton Chinese`: `80.3000`

## Answer - More correct approach
The more correct strategy (given available data) is **population-weighted averaging by language speakers**:

1. Estimate speakers per country-language pair:
   `estimated_speakers = country.population * country_language.percentage / 100`
2. Compute weighted average:
   `SUM(life_expectancy * estimated_speakers) / SUM(estimated_speakers)`

Why this is better:
- The simple average gives the same weight to a tiny country and a very large country.
- Weighted averaging reflects the expected life expectancy of an individual speaker of that language.

Example highest values (weighted, languages with >= 1,000,000 estimated speakers):
- `Japanese`: `80.5886`
- `Canton Chinese`: `79.6377`
- `Swedish`: `79.5140`

