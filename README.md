# Logistics SLA & Operations Analytics (SQL)

SQL database schema, operational KPI queries, and SLA breach root-cause analysis for a multi-hub delivery network.

## Business Problem
Operations teams need daily visibility into late deliveries, hub bottlenecks, and carrier reliability to keep On-Time Delivery (OTD) above the 95% SLA target.

## Artifacts
- [Database Schema](sql/schema.sql) — Normalized tables for shipments, hubs, and carriers with sample data
- [SLA Analysis Queries](sql/sla-queries.sql) — 6 production-style SQL queries covering OTD %, breach rates, hub delays, and carrier rankings
- [KPI & Dashboard Spec](docs/dashboard-spec.md) — Metric definitions, alert thresholds, and executive dashboard layout

## Key Metrics Tracked
- **On-Time Delivery (OTD %):** Percentage of delivered shipments arriving on or before promised SLA
- **SLA Breach Rate:** Percentage of shipments delayed past promised delivery timestamp
- **Average Delay Hours:** Mean delay duration for breached shipments only
- **Hub Bottleneck Index:** Breach volume grouped by origin/destination hub
