# Day 1: Delta Lake (ACID, time travel, UNDROP)

## Question
"What is Delta Lake, what does it give you over plain Parquet, and why choose a lakehouse over a traditional data warehouse?"

## Analogy
A bank passbook. Parquet files are the cash in the drawer. The Delta log is the passbook, which records every deposit and withdrawal in order, so you can see the balance on any past date, undo a wrong entry, and stop two tellers from posting conflicting entries.

## Narration (60–90 sec)
Delta Lake is Parquet files plus a transaction log, the `_delta_log` folder. Every write is a commit in that log, and that gives the lake four warehouse features:
- **ACID:** readers never see half-written data, and concurrent writers don't corrupt the table.
- **DML:** MERGE, UPDATE and DELETE, so SCD2 and CDC run directly on the lake.
- **Schema enforcement:** a bad file can't silently change the table structure.
- **Time travel:** every version is queryable, for audit, rollback and reproducible reports.

Compared with a traditional warehouse, I get the same reliability on cheap, open cloud storage, with storage and compute scaling separately. One copy of the data serves BI, engineering and ML, with no proprietary format lock-in.

## Example in context
In a finance platform, a bad GL load sets amounts to zero. I check `DESCRIBE HISTORY`, query the version before the load to confirm the damage, then `RESTORE` to it. That takes minutes, with no backup ticket. If someone drops a managed table, `UNDROP` brings it back within seven days. For audit, I can show exactly what the table looked like at month-end close.

## Likely follow-up
**How does VACUUM affect time travel?** VACUUM removes files that no version within the retention period (default 7 days) still needs. After that you can't time travel past the window, so set retention to match the audit requirement.

## Proof line
I simulated a bad GL load, confirmed the impact by querying the version before it, rolled back with RESTORE in seconds, and recovered a dropped table with UNDROP. The rollback itself showed up as a new version in history, so the audit trail stayed intact.
