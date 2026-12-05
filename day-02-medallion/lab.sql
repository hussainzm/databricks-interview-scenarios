-- Day 2 lab: medallion on TPC-H, Databricks Free Edition
USE CATALOG sprint;                 -- or: workspace
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;

-- BRONZE: raw, append-only, lineage columns
CREATE OR REPLACE TABLE bronze.orders_raw AS
SELECT *, current_timestamp() AS _ingest_time, 'tpch.orders' AS _source
FROM samples.tpch.orders;

-- simulate a source re-send (duplicates)
INSERT INTO bronze.orders_raw
SELECT *, current_timestamp(), 'tpch.orders' FROM samples.tpch.orders LIMIT 500;

SELECT count(*) AS rows, count(DISTINCT o_orderkey) AS unique_orders FROM bronze.orders_raw;

-- SILVER: clean, typed, deduplicated, conformed
CREATE OR REPLACE TABLE silver.orders AS
SELECT o_orderkey AS order_id,
       o_custkey  AS customer_id,
       CAST(o_orderdate AS DATE) AS order_date,
       CAST(o_totalprice AS DECIMAL(18,2)) AS amount,
       CASE o_orderstatus WHEN 'F' THEN 'FULFILLED'
                          WHEN 'O' THEN 'OPEN' ELSE 'PARTIAL' END AS status,
       _ingest_time
FROM bronze.orders_raw
WHERE o_totalprice > 0
QUALIFY row_number() OVER (PARTITION BY o_orderkey ORDER BY _ingest_time DESC) = 1;

CREATE OR REPLACE TABLE silver.customer AS
SELECT c.c_custkey AS customer_id, c.c_name AS customer_name,
       c.c_mktsegment AS segment, n.n_name AS country
FROM samples.tpch.customer c
JOIN samples.tpch.nation n ON c.c_nationkey = n.n_nationkey;

-- GOLD: business-ready aggregate
CREATE OR REPLACE TABLE gold.monthly_revenue_by_country AS
SELECT date_trunc('MONTH', o.order_date) AS month,
       c.country, c.segment,
       count(*) AS orders,
       sum(o.amount) AS revenue
FROM silver.orders o
JOIN silver.customer c USING (customer_id)
GROUP BY ALL;

-- CHECKS
SELECT 'bronze' AS layer, count(*) FROM bronze.orders_raw
UNION ALL SELECT 'silver', count(*) FROM silver.orders;

SELECT * FROM gold.monthly_revenue_by_country
ORDER BY month DESC, revenue DESC LIMIT 12;

-- Bonus: Catalog Explorer → gold.monthly_revenue_by_country → Lineage tab
