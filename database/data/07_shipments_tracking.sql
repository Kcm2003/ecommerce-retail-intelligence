
-- NovaMart
-- Insert shipment records

-- Verify Shipments
SELECT
    shipment_id,
    order_id,
    tracking_number,
    courier_name,
    shipment_status,
    shipped_at,
    delivered_at
FROM retail.shipments
ORDER BY shipment_id;



-- NovaMart
-- Insert shipment tracking history

INSERT INTO retail.shipment_tracking_history
    (shipment_id, shipment_status, location, status_time)
VALUES
    (1, 'processing', 'Bhubaneswar', CURRENT_TIMESTAMP - INTERVAL '3 days'),
    (1, 'shipped', 'Bhubaneswar', CURRENT_TIMESTAMP - INTERVAL '2 days'),
    (1, 'in_transit', 'Cuttack', CURRENT_TIMESTAMP - INTERVAL '1 day'),

    (2, 'processing', 'Bhubaneswar', CURRENT_TIMESTAMP - INTERVAL '5 days'),
    (2, 'shipped', 'Bhubaneswar', CURRENT_TIMESTAMP - INTERVAL '4 days'),
    (2, 'in_transit', 'Cuttack', CURRENT_TIMESTAMP - INTERVAL '3 days'),
    (2, 'delivered', 'Rourkela', CURRENT_TIMESTAMP - INTERVAL '2 days');

-- Verify tracking history

SELECT
    tracking_id,
    shipment_id,
    shipment_status,
    location,
    status_time
FROM retail.shipment_tracking_history
ORDER BY shipment_id, status_time;

-- Add some shipment tracking 
INSERT INTO retail.shipment_tracking_history (
    shipment_id,
    shipment_status,
    location,
    status_time
)
SELECT
    s.shipment_id,
    event.status,
    event.location,
    s.shipped_at + event.day_offset * INTERVAL '1 day'
FROM retail.shipments s
CROSS JOIN (
    VALUES
        ('processing', 'Bhubaneswar', 0),
        ('shipped', 'Bhubaneswar', 1),
        ('in_transit', 'Cuttack', 2),
        ('out_for_delivery', 'Destination City', 3)
) AS event(status, location, day_offset)
WHERE NOT EXISTS (
    SELECT 1
    FROM retail.shipment_tracking_history h
    WHERE h.shipment_id = s.shipment_id
);


SELECT COUNT(*) AS total_returns
FROM retail.returns;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'retail'
  AND table_name = 'returns'
ORDER BY ordinal_position;