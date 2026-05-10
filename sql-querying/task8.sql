-- Task 8 (AdventureWorks, PostgreSQL)
-- Correlation between Vendor.CreditRating and monetary amount of purchase orders.
--
-- Note for this PostgreSQL sample:
-- PurchaseOrderHeader.TotalDue is NULL in this port.
-- We compute effective monetary amount as SubTotal + TaxAmt + Freight.

WITH vendor_totals AS (
    SELECT
        v."BusinessEntityID" AS vendor_id,
        v."CreditRating"::numeric AS credit_rating,
        COALESCE(SUM(poh."SubTotal" + poh."TaxAmt" + poh."Freight"), 0)::numeric AS total_amount
    FROM "Purchasing"."Vendor" v
    LEFT JOIN "Purchasing"."PurchaseOrderHeader" poh
        ON poh."VendorID" = v."BusinessEntityID"
    GROUP BY v."BusinessEntityID", v."CreditRating"
)
SELECT
    credit_rating::int AS credit_rating,
    COUNT(*) AS vendor_count,
    ROUND(SUM(total_amount), 2) AS total_amount_sum,
    ROUND(AVG(total_amount), 2) AS avg_total_amount_per_vendor,
    ROUND(percentile_cont(0.5) WITHIN GROUP (ORDER BY total_amount)::numeric, 2) AS median_total_amount_per_vendor
FROM vendor_totals
GROUP BY credit_rating
ORDER BY credit_rating;

-- Pearson correlation across vendors.
WITH vendor_totals AS (
    SELECT
        v."BusinessEntityID" AS vendor_id,
        v."CreditRating"::numeric AS credit_rating,
        COALESCE(SUM(poh."SubTotal" + poh."TaxAmt" + poh."Freight"), 0)::numeric AS total_amount
    FROM "Purchasing"."Vendor" v
    LEFT JOIN "Purchasing"."PurchaseOrderHeader" poh
        ON poh."VendorID" = v."BusinessEntityID"
    GROUP BY v."BusinessEntityID", v."CreditRating"
)
SELECT
    ROUND(CORR(total_amount::double precision, credit_rating::double precision)::numeric, 6)
        AS corr_creditrating_total_amount
FROM vendor_totals;

