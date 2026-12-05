# Databricks Interview Scenarios: 15-Day Sprint

Real scenario questions from data-architect interviews, each with a short spoken-style answer, followed by a hands-on lab built on **Databricks Free Edition**.

**Format of each day:**
- `scenario.md`: the question, a 60–90 second narration, an example in context, and a likely follow-up
- `lab.sql` / `lab.py`: code that runs on Free Edition (serverless) in about 30 minutes
- Proof line: what the lab showed

Client and employer names are replaced with generic labels.

## Progress

| Day | Topic | Scenario | Lab | Status |
|---|---|---|---|---|
| 01 | Delta Lake: ACID, time travel, UNDROP | Delta vs Parquet; why lakehouse over a DW | Bad-load rollback with RESTORE, UNDROP | ✅ [done](day-01-delta-lake/) |
| 02 | Medallion architecture | New platform: batch + real-time | Bronze → silver → gold on TPC-H | ✅ [done](day-02-medallion/) |
| 03 | Ingestion patterns | Choosing an ingestion pattern per source | Auto Loader, checkpoint, schema rescue | ⏳ |
| 04 | SCD2 + idempotency | Write a MERGE for SCD2 | SCD2 MERGE, rerun-safe | ⏳ |
| 05 | Streaming fundamentals | Source breaks: how not to lose data | Rate source, checkpoint restart | ⏳ |
| 06 | Watermarks + late data | Real-time + history in one report | Windowed agg, dedupe within watermark | ⏳ |
| 07 | Review | Re-drill lowest scores | Rebuild ingestion + SCD2 from memory | ⏳ |
| 08 | Data quality | DQ beyond nulls; warn vs fail | Declarative pipeline expectations + quarantine | ⏳ |
| 09 | Metadata-driven DQ | Governance, lineage, reconciliation | Rules table → expect_all; recon check | ⏳ |
| 10 | Unity Catalog | RBAC vs ABAC | Grants, row filter, column mask, tags | ⏳ |
| 11 | Performance | Partitioning vs liquid clustering | Clustered vs unclustered query profile | ⏳ |
| 12 | Cost + commercials | Why this platform; cost impact | Billing system table, unit-cost KPI | ⏳ |
| 13 | Orchestration + CI/CD | ADF + Databricks vs pure Databricks | Multi-task job, Asset Bundle YAML | ⏳ |
| 14 | Data Vault + AI | Data Vault on lakehouse; AI footprint | Hub/Link/Sat + ai_query mapping | ⏳ |
| 15 | Capstone | Full design round | ADR + 20-min mock | ⏳ |
