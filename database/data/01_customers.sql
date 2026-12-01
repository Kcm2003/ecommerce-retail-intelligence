
-- NovaMart
-- >> Insert additional customer records

INSERT INTO retail.customers
    (first_name, last_name, email, phone, created_at)
VALUES
    ('Arjun', 'Mishra', 'arjun.mishra@gmail.com', '+919876540001', CURRENT_TIMESTAMP),
    ('Ananya', 'Das', 'ananya.das@gmail.com', '+919876540002', CURRENT_TIMESTAMP),
    ('Rohit', 'Patel', 'rohit.patel@gmail.com', '+919876540003', CURRENT_TIMESTAMP),
    ('Priyanka', 'Sahoo', 'priyanka.sahoo@gmail.com', '+919876540004', CURRENT_TIMESTAMP),
    ('Vikash', 'Kumar', 'vikash.kumar@gmail.com', '+919876540005', CURRENT_TIMESTAMP),
    ('Pooja', 'Nayak', 'pooja.nayak@gmail.com', '+919876540006', CURRENT_TIMESTAMP),
    ('Sandeep', 'Rout', 'sandeep.rout@gmail.com', '+919876540007', CURRENT_TIMESTAMP),
    ('Neha', 'Sharma', 'neha.sharma@gmail.com', '+919876540008', CURRENT_TIMESTAMP),
    ('Manoj', 'Behera', 'manoj.behera@gmail.com', '+919876540009', CURRENT_TIMESTAMP),
    ('Snehal', 'Mohanty', 'snehal.mohanty@gmail.com', '+919876540010', CURRENT_TIMESTAMP),
    ('Rahul', 'Jena', 'rahul.jena@gmail.com', '+919876540011', CURRENT_TIMESTAMP),
    ('Swati', 'Panda', 'swati.panda@gmail.com', '+919876540012', CURRENT_TIMESTAMP),
    ('Deepak', 'Reddy', 'deepak.reddy@gmail.com', '+919876540013', CURRENT_TIMESTAMP),
    ('Kavita', 'Rao', 'kavita.rao@gmail.com', '+919876540014', CURRENT_TIMESTAMP),
    ('Abhishek', 'Mohapatra', 'abhishek.mohapatra@gmail.com', '+919876540015', CURRENT_TIMESTAMP),
    ('Meera', 'Patnaik', 'meera.patnaik@gmail.com', '+919876540016', CURRENT_TIMESTAMP);

-- Verify customer records
SELECT
    customer_id,
    first_name,
    last_name,
    email,
    phone
FROM retail.customers
ORDER BY customer_id;

-- count 
SELECT
    COUNT(*) AS total_customers,
    MIN(customer_id) AS first_customer_id,
    MAX(customer_id) AS last_customer_id,
    COUNT(DISTINCT customer_id) AS unique_customer_ids
FROM retail.customers;
