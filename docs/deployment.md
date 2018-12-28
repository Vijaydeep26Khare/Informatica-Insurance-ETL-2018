# Deployment

## Prerequisites

- Informatica PowerCenter 10.x or compatible 9.x export format
- SQL Server 2016/2017 or a compatible enterprise database
- Service account with least-privilege read/write access
- Batch scheduler such as Windows Task Scheduler or Control-M

## Database setup

```sql
sqlcmd -S <server> -d <database> -i sql/01_create_source.sql
sqlcmd -S <server> -d <database> -i sql/02_create_warehouse.sql
```

## Parameter files

Update `config/dev.params.txt` or create environment-specific copies. Parameter files contain database, staging, archive, and reject settings. Secrets must be supplied through the scheduler or Informatica password vault, never committed to Git.

## Informatica import

Import the XML exports from `informatica/mappings/` and `informatica/workflows/` into the appropriate folder. Replace connection names and parameter references with values approved for the target environment.

The XML files are portable design examples and may require import-time adjustment for the exact PowerCenter maintenance release.

## Operational run

```bat
scripts\run_daily.bat dev
```

For scheduled execution, set the batch working directory and retain logs for at least the repository's documented retention period.
