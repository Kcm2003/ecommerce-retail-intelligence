
-- NovaMart 
-- Insert return records

INSERT INTO retail.returns
    (order_item_id, return_reason, return_status)
VALUES
    (6, 'Product damaged during delivery', 'completed'),
    (4, 'Customer changed their mind', 'requested');

-- Verify returns
SELECT
    return_id,
    order_item_id,
    return_reason,
    return_status,
    requested_at
FROM retail.returns
ORDER BY return_id;


-- NovaMart 
-- Insert customer reviews

-- Verify reviews
SELECT
    review_id,
    customer_id,
    product_id,
    rating,
    review_text,
    created_at
FROM retail.reviews
ORDER BY review_id;

-- insert return
INSERT INTO retail.returns (
    order_item_id,
    return_reason,
    return_status
)
SELECT
    oi.order_item_id,
    'Product damaged during delivery',
    'approved'
FROM retail.order_items oi
WHERE NOT EXISTS (
    SELECT 1
    FROM retail.returns r
    WHERE r.order_item_id = oi.order_item_id
)
ORDER BY oi.order_item_id
LIMIT 3;

-- Insert riview
INSERT INTO retail.reviews (
    customer_id,
    product_id,
    rating,
    review_text
)
SELECT
    c.customer_id,
    p.product_id,
    (1 + (c.customer_id + p.product_id) % 5)::SMALLINT,
    'Good product and satisfied with the purchase.'
FROM retail.customers c
CROSS JOIN retail.products p
WHERE NOT EXISTS (
    SELECT 1
    FROM retail.reviews r
    WHERE r.customer_id = c.customer_id
      AND r.product_id = p.product_id
)
ORDER BY c.customer_id, p.product_id
LIMIT 20;

SELECT *
FROM retail.reviews
WHERE rating NOT BETWEEN 1 AND 5;