-- 1. Overall On-Time Delivery (OTD %) & SLA Breach Rate
SELECT
    COUNT(*) AS total_delivered,
    SUM(CASE WHEN actual_delivery_at <= promised_delivery_at THEN 1 ELSE 0 END) AS on_time_count,
    SUM(CASE WHEN actual_delivery_at > promised_delivery_at THEN 1 ELSE 0 END) AS breached_count,
    ROUND(100.0 * SUM(CASE WHEN actual_delivery_at <= promised_delivery_at THEN 1 ELSE 0 END) / COUNT(*), 2) AS otd_percentage,
    ROUND(100.0 * SUM(CASE WHEN actual_delivery_at > promised_delivery_at THEN 1 ELSE 0 END) / COUNT(*), 2) AS breach_rate_pct
FROM shipments
WHERE status = 'DELIVERED';

-- 2. Average Delay Hours (Breached Shipments Only)
SELECT
    ROUND(AVG(EXTRACT(EPOCH FROM (actual_delivery_at - promised_delivery_at)) / 3600.0), 2) AS avg_delay_hours
FROM shipments
WHERE status = 'DELIVERED'
  AND actual_delivery_at > promised_delivery_at;

-- 3. Carrier SLA Performance Ranking
SELECT
    c.carrier_name,
    c.service_tier,
    COUNT(s.shipment_id) AS delivered_shipments,
    ROUND(100.0 * SUM(CASE WHEN s.actual_delivery_at <= s.promised_delivery_at THEN 1 ELSE 0 END) / COUNT(s.shipment_id), 2) AS otd_percentage
FROM shipments s
JOIN carriers c ON s.carrier_id = c.carrier_id
WHERE s.status = 'DELIVERED'
GROUP BY c.carrier_name, c.service_tier
ORDER BY otd_percentage DESC;

-- 4. Hub Bottleneck Analysis (Origin Hub Breach Volume)
SELECT
    h.hub_name AS origin_hub,
    h.region,
    COUNT(s.shipment_id) AS total_dispatched,
    SUM(CASE WHEN s.actual_delivery_at > s.promised_delivery_at THEN 1 ELSE 0 END) AS late_shipments
FROM shipments s
JOIN hubs h ON s.origin_hub_id = h.hub_id
WHERE s.status = 'DELIVERED'
GROUP BY h.hub_name, h.region
ORDER BY late_shipments DESC;

-- 5. Active In-Transit Shipments at Risk of SLA Breach
SELECT
    shipment_id,
    origin_hub_id,
    dest_hub_id,
    promised_delivery_at,
    status
FROM shipments
WHERE status = 'IN_TRANSIT'
  AND promised_delivery_at <= CURRENT_TIMESTAMP + INTERVAL '24 hours';

-- 6. Daily Dispatch vs. Breach Trend
SELECT
    DATE(dispatched_at) AS dispatch_date,
    COUNT(*) AS total_shipments,
    SUM(CASE WHEN actual_delivery_at > promised_delivery_at THEN 1 ELSE 0 END) AS breached_shipments
FROM shipments
WHERE status = 'DELIVERED'
GROUP BY DATE(dispatched_at)
ORDER BY dispatch_date;
