
-- NovaMart 
-- >> Insert additional products
INSERT INTO retail.products
    (category_id, product_name, sku, price, description)
VALUES
    (1, 'HP Pavilion Laptop', 'ELEC-LAP-002', 62000.00, 'HP laptop for personal and office use'),
    (1, 'Apple iPhone 15', 'ELEC-MOB-002', 65000.00, 'Apple smartphone'),
    (1, 'Boat Bluetooth Speaker', 'ELEC-SPK-001', 2499.00, 'Portable Bluetooth speaker'),
    (1, 'Logitech Wireless Mouse', 'ELEC-MOU-001', 899.00, 'Wireless computer mouse'),
    (1, 'Samsung LED Monitor', 'ELEC-MON-001', 12500.00, 'Full HD computer monitor'),
    (2, 'Womens Cotton Kurti', 'CLO-KUR-001', 899.00, 'Cotton kurti for women'),
    (2, 'Mens Formal Shirt', 'CLO-SHI-001', 1199.00, 'Formal shirt for men'),
    (2, 'Womens Denim Jeans', 'CLO-JEA-002', 1499.00, 'Denim jeans for women'),
    (2, 'Sports Running Shoes', 'CLO-SHO-001', 2499.00, 'Running shoes for sports'),
    (2, 'Cotton Bedsheet', 'CLO-BED-001', 999.00, 'Double bed cotton bedsheet'),
    (3, 'Air Conditioner 1.5 Ton', 'HOME-AC-001', 38000.00, '1.5 ton split air conditioner'),
    (3, 'Microwave Oven', 'HOME-MIC-001', 8500.00, 'Convection microwave oven'),
    (3, 'Electric Kettle', 'HOME-KET-001', 1299.00, 'Electric water kettle'),
    (3, 'Washing Machine', 'HOME-WAS-001', 22000.00, 'Fully automatic washing machine'),
    (3, 'Vacuum Cleaner', 'HOME-VAC-001', 5500.00, 'Portable vacuum cleaner'),
    (4, 'Python Programming Book', 'BOOK-PYT-001', 750.00, 'Beginner Python programming guide'),
    (4, 'Data Structures and Algorithms', 'BOOK-DSA-001', 899.00, 'DSA learning reference book'),
    (4, 'Database Management Systems', 'BOOK-DBM-001', 650.00, 'Database concepts and SQL'),
    (4, 'Machine Learning Fundamentals', 'BOOK-ML-001', 999.00, 'Introduction to machine learning'),
    (5, 'Football', 'SPORT-FOT-001', 799.00, 'Standard size football'),
    (5, 'Badminton Racket', 'SPORT-BAD-001', 1299.00, 'Badminton racket for beginners');



-- Insert 8 suppliers
INSERT INTO retail.suppliers
    (supplier_name, email, phone)
VALUES
    ('TechWorld Distributors', 'sales@techworld.com', '+919876541001'),
    ('Fashion Hub Suppliers', 'contact@fashionhub.com', '+919876541002'),
    ('HomeStyle Traders', 'info@homestyle.com', '+919876541003'),
    ('BookPoint Distributors', 'sales@bookpoint.com', '+919876541004'),
    ('SportsGear Wholesale', 'contact@sportsgear.com', '+919876541005'),
    ('Digital Products India', 'support@digitalproducts.com', '+919876541006'),
    ('Metro Wholesale Traders', 'info@metrowholesale.com', '+919876541007'),
    ('Global Retail Supplies', 'sales@globalretail.com', '+919876541008');

-- Verify the table
SELECT
    supplier_id,
    supplier_name,
    email,
    phone
FROM retail.suppliers
ORDER BY supplier_id;

-- counting the total suppliers
SELECT COUNT(*) AS total_suppliers
FROM retail.suppliers;


-- Insert supplier-product relationships
-- 40 relationships
INSERT INTO retail.supplier_products
    (supplier_id, product_id, supplier_price)
VALUES
    (1, 1, 48000.00),
    (1, 2, 21500.00),
    (1, 3, 1500.00),
    (1, 10, 54000.00),
    (1, 11, 57000.00),
    (1, 12, 1900.00),
    (1, 13, 650.00),
    (1, 14, 10500.00),

    (2, 4, 420.00),
    (2, 5, 950.00),
    (2, 15, 650.00),
    (2, 16, 850.00),
    (2, 17, 1100.00),
    (2, 18, 1800.00),
    (2, 19, 700.00),

    (3, 6, 1800.00),
    (3, 7, 22000.00),
    (3, 20, 31000.00),
    (3, 21, 6500.00),
    (3, 22, 850.00),
    (3, 23, 18000.00),
    (3, 24, 4200.00),

    (4, 8, 420.00),
    (4, 25, 500.00),
    (4, 26, 620.00),
    (4, 27, 450.00),
    (4, 28, 700.00),

    (5, 9, 1000.00),
    (5, 18, 1850.00),
    (5, 29, 550.00),
    (5, 30, 900.00),

    (6, 10, 55000.00),
    (6, 11, 58000.00),
    (6, 12, 1950.00),
    (6, 14, 10800.00),

    (7, 6, 1900.00),
    (7, 20, 31500.00),
    (7, 21, 6800.00),

    (8, 25, 520.00),
    (8, 30, 950.00);

SELECT COUNT(*) AS total_supplier_products
FROM retail.supplier_products;