# Informatica Insurance ETL 2018

A portfolio-style insurance data warehouse ETL project based on a 2018 Informatica PowerCenter architecture. It demonstrates source-to-target design for policy, customer, claim, and premium data with audit controls, slowly changing dimensions, reject handling, and repeatable batch execution.

> This repository is a sanitized reference implementation. It does not contain client credentials or proprietary deployment artifacts.

## Project layout

```text
config/                 Environment and parameter files
data/sample/            Small source and expected-output datasets
docs/                   Architecture and deployment guidance
informatica/mappings/   Informatica-style mapping exports
informatica/workflows/  Informatica-style workflow exports
sql/                    Source, warehouse, utility, and validation scripts
scripts/               Local SQL and batch runner examples
tests/                  SQL validation queries
```

## Insurance data flow

```text
Flat file / source staging
        |
        v
STG tables -> validation -> dimensions/facts
        |
        +-> DW_CUSTOMER_SCD2
        +-> DW_POLICY
        +-> DW_CLAIM
        +-> DW_PREMIUM_FACT
        +-> ETL_CONTROL / ETL_REJECT
```

## Quick start

1. Use SQL Server-compatible scripts (SQL Server 2016/2017 or compatible syntax).
2. Run `sql/01_create_source.sql`, then `sql/02_create_warehouse.sql`.
3. Load the CSV files from `data/sample/` into the matching staging tables.
4. Run `sql/03_load_warehouse.sql`.
5. Run validation checks in `tests/validation.sql`.

PowerShell and Windows batch examples are in `scripts/`.

## Data model

- `DW_CUSTOMER_SCD2`: customer attributes with effective dates and a current-row flag
- `DW_POLICY`: policy dimension with active-period history
- `DW_CLAIM`: claim fact/dimension details
- `DW_PREMIUM_FACT`: premium transactions at policy/day grain
- `ETL_CONTROL`: batch status and row-count audit
- `ETL_REJECT`: rejected source records and reason codes

See [architecture](docs/architecture.md) and [deployment](docs/deployment.md).
