
-- ==========================================
-- NovaMart Phase 6
-- Orders and Order Items
-- ==========================================

-- Step 1: Insert 47 new orders

INSERT INTO retail.orders (
    order_id,
    customer_id,
    order_date,
    status,
    total_amount
)
OVERRIDING SYSTEM VALUE
SELECT
    s.new_order_id,
    (ARRAY[
        1, 2, 3, 4, 33, 34, 35, 36, 37, 38,
        39, 40, 41, 42, 43, 44, 45, 46, 47, 48
    ])[((s.new_order_id - 4) % 20) + 1],
    CURRENT_TIMESTAMP - ((50 - s.new_order_id) * INTERVAL '1 day'),
    CASE
        WHEN s.new_order_id % 10 = 0 THEN 'cancelled'
        WHEN s.new_order_id % 4 = 0 THEN 'delivered'
        WHEN s.new_order_id % 3 = 0 THEN 'shipped'
        WHEN s.new_order_id % 2 = 0 THEN 'confirmed'
        ELSE 'pending'
    END,
    0.00
FROM generate_series(4, 50) AS s(new_order_id);


-- Step 2: Insert 94 order items

INSERT INTO retail.order_items (
    order_id,
    product_id,
    quantity,
    unit_price
)
SELECT
    s.new_order_id,
    ((s.new_order_id * 2 + i.item_no * 7 - 1) % 30) + 1,
    ((s.new_order_id + i.item_no) % 3) + 1,
    p.price
FROM generate_series(4, 50) AS s(new_order_id)
CROSS JOIN generate_series(1, 2) AS i(item_no)
JOIN retail.products p
    ON p.product_id =
       ((s.new_order_id * 2 + i.item_no * 7 - 1) % 30) + 1;


-- Step 3: Calculate the correct total for each new order

UPDATE retail.orders o
SET total_amount = totals.calculated_total
FROM (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS calculated_total
    FROM retail.order_items
    WHERE order_id BETWEEN 4 AND 50
    GROUP BY order_id
) totals
WHERE o.order_id = totals.order_id;

--verify the table
SELECT
    order_id,
    customer_id,
    total_amount
FROM retail.orders
ORDER BY order_id;