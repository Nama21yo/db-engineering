# DB Engineering

This repository contains hands-on database engineering and analytics exercises, implemented with PostgreSQL and Docker.

Current focus areas:
- `world` sample database tasks (data profiling, density metrics, capital-population analysis, language-level aggregation)
- `AdventureWorks` tasks (historical department staffing, exchange-rate volatility, recursive hierarchies, correlation analysis)

## Repository Structure

- `sql-querying/`
  - `task1.sql` ... `task9.sql`: runnable SQL solutions
  - `task1.md` ... `task9.md`: result summaries and analysis
  - `Dockerfile`: query-runner image
  - `run_all.sh`: executes all task queries in order
- `justfile`: useful commands for spinning up databases and running queries

## Prerequisites

- Docker
- `just` (optional, for convenience commands)

## Quick Start

1. Create a Docker network:
   - `just create-network`
2. Start both databases:
   - `just start-world`
   - `just start-adventureworks`
3. Build query runner:
   - `just build-runner`
4. Run all tasks:
   - `just run-all`

## Notes

- `world` tasks use `task1.sql` to `task4.sql`.
- `AdventureWorks` tasks use `task5.sql` to `task9.sql`.
- Task analyses and answers are documented in the paired `.md` files.
- In this PostgreSQL AdventureWorks sample, `PurchaseOrderHeader.TotalDue` can be null; monetary analysis uses `SubTotal + TaxAmt + Freight`.

