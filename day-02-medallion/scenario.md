# Day 2: Medallion architecture (bronze → silver → gold)

## Question
"You're designing a new platform with many sources and formats, some batch and some real-time. What key aspects do you consider?"

## Analogy
A restaurant kitchen. **Bronze** is the delivery bay: everything accepted as delivered and labelled. **Silver** is the prep station: washed, cut, bad items thrown out, standard portions. **Gold** is the plated dish, made for a specific order. You never cook straight from the truck, and you never throw away the delivery slip.

## Narration (60–90 sec)
Before drawing anything, I ask three questions:
1. **How fast is the data needed?** Decides streaming vs batch.
2. **How does each source send data?** Events/CDC, files or APIs. Decides the ingestion tool.
3. **How long do we keep it, and who audits it?** Decides storage, retention and governance.

Then a medallion lakehouse on Delta, governed by Unity Catalog:
- **Bronze:** raw, append-only, with ingest metadata. The audit record; I can replay from it.
- **Silver:** cleaned, typed, deduplicated, conformed, with DQ rules and quarantine. Entity-level truth.
- **Gold:** business-ready stars and aggregates for BI and AI.

Live sources go through Kafka/Event Hubs into streaming tables, daily files through Auto Loader, databases through Lakeflow Connect CDC. Cross-cutting: metadata-driven ingestion (new source = config, not code), Unity Catalog for access and lineage, CI/CD with Asset Bundles, and cost control with serverless and triggered batch runs.

## Example in context
Finance platform: Billing needs near-real-time, so CDC goes into streaming tables. GL and OPEX send daily files, so Auto Loader with `availableNow`. Audit needs 7–10 years, so bronze is retained and silver is SCD2. Gold is a revenue star for Power BI. One design, both latencies, and each layer has one job.

## Likely follow-up
**Why not load straight into gold?** Without bronze you can't replay when logic changes or a bug is found, and you lose the record of what the source actually sent. Storage is cheap; a re-extract is expensive or sometimes impossible.

## Proof line
I built all three layers myself. Bronze kept the source's duplicate re-send as-is for audit, silver deduplicated on the business key and enforced types and a DQ rule, and gold gave a ready revenue-by-country table. Unity Catalog drew the lineage across all three automatically.
