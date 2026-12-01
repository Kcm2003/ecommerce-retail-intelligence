
-- NovaMart 
-- >> Insert customer addresses

INSERT INTO retail.customer_addresses
    (customer_id, address_type, address_line, city, state, postal_code)
VALUES
    (1, 'Home', 'Plot 12, Jayadev Vihar', 'Bhubaneswar', 'Odisha', '751013'),
    (1, 'Office', 'Infocity Road, Patia', 'Bhubaneswar', 'Odisha', '751024'),
    (2, 'Home', 'Saheed Nagar', 'Bhubaneswar', 'Odisha', '751007'),
    (3, 'Home', 'Civil Township', 'Rourkela', 'Odisha', '769004'),
    (4, 'Home', 'Khandagiri', 'Bhubaneswar', 'Odisha', '751030'),
    (33, 'Home', 'Bapuji Nagar', 'Bhubaneswar', 'Odisha', '751009'),
    (34, 'Home', 'Nayapalli', 'Bhubaneswar', 'Odisha', '751012'),
    (35, 'Home', 'College Square', 'Cuttack', 'Odisha', '753003'),
    (36, 'Home', 'Civil Lines', 'Sambalpur', 'Odisha', '768001'),
    (37, 'Home', 'Unit 4', 'Bhubaneswar', 'Odisha', '751001'),
    (38, 'Home', 'Chandrasekharpur', 'Bhubaneswar', 'Odisha', '751016'),
    (39, 'Home', 'Badambadi', 'Cuttack', 'Odisha', '753012'),
    (40, 'Home', 'Gopalpur', 'Berhampur', 'Odisha', '760001'),
    (41, 'Home', 'Nayagarh Road', 'Khordha', 'Odisha', '752055'),
    (42, 'Home', 'Main Road', 'Puri', 'Odisha', '752001'),
    (43, 'Home', 'Station Road', 'Balasore', 'Odisha', '756001'),
    (44, 'Home', 'Biju Patnaik Colony', 'Angul', 'Odisha', '759122'),
    (45, 'Home', 'Market Road', 'Jajpur', 'Odisha', '755001'),
    (46, 'Home', 'Ring Road', 'Sambalpur', 'Odisha', '768002'),
    (47, 'Home', 'Gandhi Nagar', 'Koraput', 'Odisha', '764020'),
    (48, 'Home', 'Main Market', 'Jharsuguda', 'Odisha', '768201'),
    (33, 'Office', 'Janpath Road', 'Bhubaneswar', 'Odisha', '751001'),
    (35, 'Office', 'Link Road', 'Cuttack', 'Odisha', '753012'),
    (37, 'Office', 'Rasulgarh Industrial Estate', 'Bhubaneswar', 'Odisha', '751010'),
    (39, 'Office', 'Choudwar Industrial Area', 'Cuttack', 'Odisha', '754025'),
    (41, 'Office', 'Khordha Industrial Estate', 'Khordha', 'Odisha', '752057'),
    (43, 'Office', 'Industrial Estate', 'Balasore', 'Odisha', '756019'),
    (45, 'Office', 'Jajpur Road Industrial Area', 'Jajpur', 'Odisha', '755019'),
    (47, 'Office', 'Damanjodi', 'Koraput', 'Odisha', '763008'),
    (48, 'Office', 'Industrial Estate', 'Jharsuguda', 'Odisha', '768202');

-- Verify the inserted addresses
SELECT COUNT(*) AS total_addresses
FROM retail.customer_addresses;

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(a.address_id) AS address_count
FROM retail.customers c
LEFT JOIN retail.customer_addresses a
    ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY c.customer_id;