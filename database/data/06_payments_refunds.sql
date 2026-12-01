
-- NovaMart
-- >> Insert payment records

INSERT INTO retail.payments
    (order_id, payment_method, payment_status,
     amount, transaction_reference)
VALUES
    (1, 'UPI', 'completed', 58998.00, 'TXN-NOVA-1001'),
    (2, 'Debit Card', 'pending', 26998.00, 'TXN-NOVA-1002'),
    (3, 'Credit Card', 'completed', 2799.00, 'TXN-NOVA-1003');

-- Verify the payments
SELECT
    payment_id,
    order_id,
    payment_method,
    payment_status,
    amount
FROM retail.payments
ORDER BY payment_id;


-- NovaMart
-- Insert refund records

INSERT INTO retail.refunds
    (payment_id, refund_amount, refund_reason, refund_status)
VALUES
    (3, 500.00, 'Product damaged during delivery', 'completed'),
    (1, 1500.00, 'Partial order cancellation', 'pending');

-- Verify refunds
SELECT
    refund_id,
    payment_id,
    refund_amount,
    refund_reason,
    refund_status,
    refunded_at
FROM retail.refunds
ORDER BY refund_id;



-- ==========================================
-- NovaMart
-- Additional Payments (Orders 4 to 50)
-- ==========================================


-- Insert payments only for orders that do not already have one

INSERT INTO retail.payments (
    order_id,
    payment_method,
    payment_status,
    amount,
    transaction_reference,
    paid_at
)
SELECT
    o.order_id,
    CASE
        WHEN o.order_id % 4 = 0 THEN 'UPI'
        WHEN o.order_id % 4 = 1 THEN 'Debit Card'
      ELSE 'DTDC'
    END,
    'processing',
    o.order_date + INTERVAL '1 day',
    NULL
FROM retail.orders o
WHERE o.status NOT IN ('cancelled', 'pending')
  AND NOT EXISTS (
      SELECT 1
      FROM retail.shipments s
      WHERE s.order_id = o.order_id
  )
ORDER BY o.order_id
LIMIT 12;     WHEN o.order_id % 4 = 2 THEN 'Credit Card'
        ELSE 'Net Banking'
    END,
    CASE
        WHEN o.status = 'cancelled' THEN 'failed'
        WHEN o.status = 'pending' THEN 'pending'
        ELSE 'completed'
    END,
    o.total_amount,
    'TXN-NOVA-PH6-' || o.order_id::VARCHAR,
    CASE
        WHEN o.status = 'pending' THEN NULL
        ELSE o.order_date
    END
FROM retail.orders o
WHERE o.order_id BETWEEN 4 AND 50
AND NOT EXISTS (
    SELECT 1
    FROM retail.payments p
    WHERE p.order_id = o.order_id
);


SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'retail'
  AND table_name = 'shipment_tracking_history'
ORDER BY ordinal_position;