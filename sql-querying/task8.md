# Task 8 - AdventureWorks

## SQL Dialect
PostgreSQL 16

## Relevant DDL (key fields)
- `"Purchasing"."Vendor"("BusinessEntityID", "CreditRating", ...)`
- `"Purchasing"."PurchaseOrderHeader"("VendorID", "SubTotal", "TaxAmt", "Freight", "TotalDue", ...)`

## Query File
- `task8.sql`

## Analysis
I aggregated each vendor's total transaction amount, then compared that against `CreditRating`.  
In this PostgreSQL sample, `"TotalDue"` is null, so the monetary amount was correctly computed as:
`SubTotal + TaxAmt + Freight`.

The Pearson correlation between vendor credit rating and total amount is `0.029665`, which is essentially near zero (no meaningful linear relationship). Group summaries by `CreditRating` also show unstable averages due to class imbalance and outliers (for example, ratings 4 and 5 have only 2 vendors each). This means, in this dataset snapshot, credit rating does not reliably explain total purchasing volume.

