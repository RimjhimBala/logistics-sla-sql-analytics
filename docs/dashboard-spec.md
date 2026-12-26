# KPI & Executive Dashboard Specification

## 1. Core KPI Definitions & Alert Thresholds

| Metric | Formula | Target | Alert Threshold | Refresh Cadence |
| :--- | :--- | :--- | :--- | :--- |
| **On-Time Delivery (OTD %)** | `(On-Time Delivered / Total Delivered) × 100` | ≥ 95.0% | < 92.0% (Red) | Hourly |
| **SLA Breach Rate** | `(Breached Delivered / Total Delivered) × 100` | ≤ 5.0% | > 8.0% (Red) | Hourly |
| **Avg Delay Hours** | Mean `(actual_delivery_at - promised_delivery_at)` for breached orders | ≤ 4.0 hrs | > 8.0 hrs (Amber) | Daily |
| **At-Risk In-Transit** | Count of `IN_TRANSIT` orders due within 24 hours | 0 unflagged | ≥ 5 orders (Amber) | Real-time (15 min) |

## 2. Dashboard Layout (Wireframe)

### Row 1 — Executive Summary Cards
- **Total Delivered (Period)** | **OTD % vs. 95% Target** | **Total Breaches** | **Avg Delay (Hrs)**

### Row 2 — Trend & Carrier Breakdown
- **Left (Line/Bar Chart):** Daily Dispatch Volume vs. SLA Breach Count (`Query 6`)
- **Right (Horizontal Bar):** Carrier SLA Performance Ranking (`Query 3`)

### Row 3 — Bottleneck & Action Queue
- **Left (Heatmap / Table):** Origin Hub Breach Volume (`Query 4`)
- **Right (Actionable Table):** At-Risk In-Transit Shipments due in ≤ 24h (`Query 5`)

## 3. Recommended Escalation Workflow
1. **Amber Alert (OTD 92%–94.9%):** Operations Lead reviews origin hub queue and contacts carrier account manager.
2. **Red Alert (OTD < 92%):** Reroute upcoming priority dispatches from affected hub to backup carrier (`ExpressLine` / `PrimeCargo`).
