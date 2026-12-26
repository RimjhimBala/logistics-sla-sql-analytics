-- Logistics SLA Analytics Schema

CREATE TABLE hubs (
    hub_id INT PRIMARY KEY,
    hub_name VARCHAR(100) NOT NULL,
    region VARCHAR(50) NOT NULL
);

CREATE TABLE carriers (
    carrier_id INT PRIMARY KEY,
    carrier_name VARCHAR(100) NOT NULL,
    service_tier VARCHAR(30) NOT NULL
);

CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY,
    origin_hub_id INT REFERENCES hubs(hub_id),
    dest_hub_id INT REFERENCES hubs(hub_id),
    carrier_id INT REFERENCES carriers(carrier_id),
    dispatched_at TIMESTAMP NOT NULL,
    promised_delivery_at TIMESTAMP NOT NULL,
    actual_delivery_at TIMESTAMP,
    status VARCHAR(20) NOT NULL -- DELIVERED, IN_TRANSIT, EXCEPTION
);

-- Sample Reference Data
INSERT INTO hubs VALUES
(1, 'Noida North Hub', 'NCR'),
(2, 'Gurugram West Hub', 'NCR'),
(3, 'Mumbai Central Hub', 'West'),
(4, 'Bengaluru East Hub', 'South');

INSERT INTO carriers VALUES
(101, 'ExpressLine', 'Priority'),
(102, 'SwiftFreight', 'Standard'),
(103, 'PrimeCargo', 'Priority');

INSERT INTO shipments VALUES
(1001, 1, 3, 101, '2026-12-01 08:00:00', '2026-12-03 18:00:00', '2026-12-03 15:30:00', 'DELIVERED'),
(1002, 1, 4, 102, '2026-12-01 09:00:00', '2026-12-04 18:00:00', '2026-12-05 06:00:00', 'DELIVERED'),
(1003, 2, 3, 103, '2026-12-02 10:00:00', '2026-12-04 18:00:00', '2026-12-04 17:45:00', 'DELIVERED'),
(1004, 2, 4, 102, '2026-12-02 11:00:00', '2026-12-05 18:00:00', '2026-12-06 14:00:00', 'DELIVERED'),
(1005, 3, 1, 101, '2026-12-03 07:30:00', '2026-12-05 18:00:00', '2026-12-05 12:00:00', 'DELIVERED'),
(1006, 1, 4, 102, '2026-12-04 08:00:00', '2026-12-07 18:00:00', NULL, 'IN_TRANSIT');
