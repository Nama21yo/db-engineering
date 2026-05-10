# Task 2 - world

## SQL Dialect
PostgreSQL 16

## Relevant DDL (key fields)
- `public.country(code char(3), name text, population int, surface_area real, ...)`

## Query File
- `task2.sql`

## Method
- Population per square mile was computed as:
  `population / (surface_area * 0.3861021585424458)`.
- `surface_area > 0` was used to avoid divide-by-zero.
- A CTE (`density`) was used, then `MIN`, `MAX`, and `percentile_cont(0.5)` for median.

## Answers
- Minimum: `0.000000`
- Maximum: `68059.132010`
- Median: `174.709015`

