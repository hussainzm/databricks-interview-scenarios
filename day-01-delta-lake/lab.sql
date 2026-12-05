-- Day 1 lab: Delta Lake on Databricks Free Edition (serverless)
-- If CREATE CATALOG is blocked, use: USE CATALOG workspace;

CREATE CATALOG IF NOT EXISTS sprint;
CREATE SCHEMA IF NOT EXISTS sprint.bronze;
USE sprint.bronze;

-- Managed Delta table from built-in sample data
CREATE OR REPLACE TABLE gl_txn AS
SELECT o_orderkey AS txn_id, o_orderdate AS txn_date, o_totalprice AS amount
FROM samples.tpch.orders
LIMIT 1000;

SELECT count(*), sum(amount) FROM gl_txn;

-- Simulate a bad load
UPDATE gl_txn SET amount = 0 WHERE txn_id < 5000;
DELETE FROM gl_txn WHERE txn_date < '1993-01-01';

-- Transaction log
DESCRIBE HISTORY gl_txn;

-- Time travel: now vs before the bad load
SELECT 'now' AS v, count(*), sum(amount) FROM gl_txn
UNION ALL
SELECT 'v0', count(*), sum(amount) FROM gl_txn VERSION AS OF 0;

-- Roll back (recorded as a new version)
RESTORE TABLE gl_txn TO VERSION AS OF 0;

-- Accidental drop + recovery
DROP TABLE gl_txn;
SHOW TABLES DROPPED IN sprint.bronze;
UNDROP TABLE gl_txn;

-- Under the hood
DESCRIBE DETAIL gl_txn;

-- Schema enforcement: this fails (wrong type)
INSERT INTO gl_txn VALUES (1, '2026-12-05', 'abc');
