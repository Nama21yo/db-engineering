# Task 7 - AdventureWorks

## SQL Dialect
PostgreSQL 16

## Relevant DDL (key fields)
- `"HumanResources"."Employee"("BusinessEntityID", "OrganizationNode", "OrganizationLevel", ...)`

## Query File
- `task7.sql`

## Commentary
The PostgreSQL AdventureWorks port does not include a direct `ManagerID` column.  
Hierarchy is encoded in `OrganizationNode` path strings (for example `/1/1/4/2/`).

The recursive solution is implemented in two stages:
1. Derive `manager_id -> employee_id` edges by mapping each node to its parent path with `regexp_replace`.
2. Use a recursive CTE to build subordination chains as strings:
   `A -> B -> C -> ...`

The produced result set includes full root-to-node chains (and therefore naturally includes subchains).

Validation on this dataset:
- Total chain rows generated: `290`
- Maximum hierarchy depth: `5`

