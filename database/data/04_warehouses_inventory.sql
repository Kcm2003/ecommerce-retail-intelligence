-- NovaMart
-- >> Insert warehouse records

INSERT INTO retail.warehouses
    (warehouse_name, city, state)
VALUES
    ('Bhubaneswar Central Warehouse', 'Bhubaneswar', 'Odisha'),
    ('Cuttack Distribution Warehouse', 'Cuttack', 'Odisha'),
    ('Rourkela Storage Warehouse', 'Rourkela', 'Odisha');

-- Verify
SELECT
    warehouse_id,
    warehouse_name,
    city,
    state
FROM retail.warehouses
ORDER BY warehouse_id;



-- NovaMart Phase 6
-- Lesson 5: Insert inventory records

INSERT INTO retail.inventory
    (product_id, warehouse_id, quantity)
VALUES
    (1, 1, 50),
    (1, 2, 20),
    (2, 1, 75),
    (2, 2, 30),
    (3, 1, 100),
    (3, 3, 40),
    (4, 1, 120),
    (4, 2, 60),
    (5, 1, 80),
    (5, 3, 35),
    (6, 1, 45),
    (6, 2, 25),
    (7, 1, 30),
    (7, 3, 15),
    (8, 1, 100),
    (8, 2, 50),
    (9, 2, 40),
    (9, 3, 20),
    (10, 1, 35),
    (10, 2, 20),
    (11, 1, 60),
    (11, 3, 25),
    (12, 1, 90),
    (12, 2, 45),
    (13, 1, 110),
    (13, 3, 55),
    (14, 1, 40),
    (14, 2, 25),
    (15, 1, 75),
    (15, 3, 30),
    (16, 1, 65),
    (16, 2, 35),
    (17, 1, 50),
    (17, 3, 25),
    (18, 2, 60),
    (18, 3, 30),
    (19, 1, 80),
    (19, 2, 40),
    (20, 1, 25),
    (20, 3, 15),
    (21, 1, 45),
    (21, 2, 20),
    (22, 1, 100),
    (22, 3, 50),
    (23, 1, 30),
    (23, 2, 15),
    (24, 1, 55),
    (24, 3, 25),
    (25, 1, 90),
    (25, 2, 45),
    (26, 1, 70),
    (26, 3, 35),
    (27, 1, 60),
    (27, 2, 30),
    (28, 1, 40),
    (28, 3, 20),
    (29, 2, 75),
    (29, 3, 40),
    (30, 1, 85),
    (30, 2, 45);


-- count 
SELECT COUNT(*) AS total_inventory
FROM retail.inventory