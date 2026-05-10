# Task 6 - AdventureWorks

## SQL Dialect
PostgreSQL 16

## Relevant DDL (key fields)
- `"Sales"."CurrencyRate"("CurrencyRateDate", "FromCurrencyCode", "ToCurrencyCode", "AverageRate", ...)`

## Query File
- `task6.sql`

## Answer
For USD->CAD (using `AverageRate`), the largest change versus the previous available date occurred on:

- `2014-02-05`
- Current rate: `1.5649`
- Previous rate: `1.5431`
- Absolute change: `0.021800`
- Percent change: `1.4127%`

