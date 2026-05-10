# Task 3 - world

## SQL Dialect
PostgreSQL 16

## Relevant DDL (key fields)
- `public.country(code char(3), name text, population int, capital int, ...)`
- `public.city(id int primary key, name text, population int, ...)`

## Query File
- `task3.sql`

## Answer
Top 10 countries with the smallest percentage of population living in the capital:

| Country | Capital | Capital Population % |
|---|---|---:|
| India | New Delhi | 0.029724 |
| United States | Washington | 0.205513 |
| Nigeria | Abuja | 0.313974 |
| Pakistan | Islamabad | 0.335180 |
| Tanzania | Dodoma | 0.563893 |
| China | Peking | 0.584866 |
| Guam | Agaña | 0.677976 |
| Côte d’Ivoire | Yamoussoukro | 0.879210 |
| Bhutan | Thimphu | 1.035782 |
| Canada | Ottawa | 1.076434 |

