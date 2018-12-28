# Architecture

## Integration pattern

The project uses a conventional Informatica PowerCenter pattern:

1. Extract source feeds from operational insurance systems or files.
2. Stage raw records in `STG_*` tables without destructive transformation.
3. Validate required fields, formats, referential keys, and business rules.
4. Update dimensions through a natural-key lookup and effective-dated history.
5. Load facts using surrogate dimensions and transaction keys.
6. Record run status and row counts for operational support.

## Batch sequence

```text
wf_Insurance_Daily
  |-- wm_Load_Customers
  |-- wm_Load_Policies
  |-- wm_Load_Claims
  `-- wm_Load_Premiums
```

Policies should load after customers. Claims and premiums should load after policies. Every mapping writes rejected records to `ETL_REJECT`.

## Audit controls

- Run ID: unique GUID or identity per batch
- Source row count
- Target insert/update counts
- Reject count
- Start/end timestamps
- Severity and return status
- Source file checksum, where applicable

## Currency and date conventions

All timestamps are UTC. Source dates are converted to `DATE` values at midnight. Monetary values are represented with `DECIMAL(18,2)`. Rates use `DECIMAL(12,6)`.
