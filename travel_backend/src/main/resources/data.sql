INSERT INTO places (name, image, rating, is_favorite)
SELECT s.name, s.image, s.rating, s.favorite
FROM (
    SELECT 1 AS position_id, 'Hoi An' AS name, 'hoian.jpg' AS image, 4.0 AS rating, TRUE AS favorite
    UNION ALL SELECT 2, 'Sai Gon', 'saigon.jpg', 4.5, TRUE
    UNION ALL SELECT 3, 'Da Nang', 'danang.jpg', 4.6, TRUE
    UNION ALL SELECT 4, 'Sa Pa', 'sapa.jpg', 4.8, TRUE
    UNION ALL SELECT 5, 'Ha Noi', 'hanoi.jpg', 4.5, FALSE
    UNION ALL SELECT 6, 'Da Lat', 'dalat.jpg', 4.7, FALSE
    UNION ALL SELECT 7, 'Ha Long', 'halong.jpg', 4.9, FALSE
    UNION ALL SELECT 8, 'Phu Quoc', 'phuquoc.jpg', 4.8, FALSE
) AS s
LEFT JOIN places p ON 1 = 1
WHERE p.id IS NULL
ORDER BY position_id;


INSERT INTO hotels (place_id, name, room, rating, price)
SELECT p.id, h.hotel_name, h.room_type, h.stars, h.rate
FROM (
    SELECT 1 AS seq, 'Hoi An' AS city, 'Lantern House' AS hotel_name, 'Garden double' AS room_type, 4.8 AS stars, 950000 AS rate
    UNION ALL SELECT 2, 'Da Nang', 'Blue Bay Hotel', 'Sea view twin', 4.6, 1250000
    UNION ALL SELECT 3, 'Da Lat', 'Pine Hill Lodge', 'Standard double', 4.5, 720000
    UNION ALL SELECT 4, 'Phu Quoc', 'Palm Cove Resort', 'Beach bungalow', 4.9, 1850000
    UNION ALL SELECT 5, 'Sai Gon', 'Saigon Garden', 'Deluxe double', 4.6, 1100000
    UNION ALL SELECT 6, 'Sa Pa', 'Cloud Terrace', 'Valley view twin', 4.7, 890000
    UNION ALL SELECT 7, 'Ha Noi', 'Lake House', 'Superior double', 4.7, 990000
    UNION ALL SELECT 8, 'Ha Long', 'Emerald Bay', 'Bay view twin', 4.8, 1320000
    UNION ALL SELECT 9, 'Hoi An', 'Riverlight Inn', 'Riverside suite', 4.9, 1450000
    UNION ALL SELECT 10, 'Da Nang', 'Sunrise Suites', 'Deluxe double', 4.8, 1560000
    UNION ALL SELECT 11, 'Da Lat', 'Camellia Villa', 'Balcony suite', 4.8, 1220000
    UNION ALL SELECT 12, 'Phu Quoc', 'Coral Garden', 'Garden twin', 4.6, 1160000
    UNION ALL SELECT 13, 'Sai Gon', 'Lotus Central', 'City view twin', 4.7, 1450000
    UNION ALL SELECT 14, 'Sa Pa', 'Mist Lodge', 'Mountain suite', 4.9, 1490000
    UNION ALL SELECT 15, 'Ha Noi', 'Old Quarter Inn', 'Classic twin', 4.5, 780000
    UNION ALL SELECT 16, 'Ha Long', 'Harbour House', 'Standard double', 4.4, 820000
) h
JOIN places p ON p.name = h.city
LEFT JOIN hotels existing ON existing.place_id = p.id AND existing.name = h.hotel_name
WHERE existing.id IS NULL
ORDER BY h.seq;

INSERT INTO flights (place_id, code, origin, arrival_city, departure, arrival, price)
SELECT p.id, f.code, f.origin, f.arrival_city, f.departure, f.arrival, f.price
FROM (
    SELECT 'Da Nang' AS city, 'TV101' AS code, 'Ha Noi' AS origin, 'Da Nang' AS arrival_city, '07:15' AS departure, '08:35' AS arrival, 1090000 AS price
    UNION ALL SELECT 'Phu Quoc', 'TV102', 'Sai Gon', 'Phu Quoc', '09:30', '10:30', 790000
    UNION ALL SELECT 'Sai Gon', 'TV103', 'Da Nang', 'Sai Gon', '13:10', '14:40', 960000
    UNION ALL SELECT 'Ha Noi', 'TV104', 'Sai Gon', 'Ha Noi', '18:45', '20:55', 1490000
    UNION ALL SELECT 'Hoi An', 'TV105', 'Ha Noi', 'Da Nang', '08:30', '09:50', 1150000
    UNION ALL SELECT 'Hoi An', 'TV106', 'Sai Gon', 'Da Nang', '16:20', '17:45', 920000
    UNION ALL SELECT 'Sa Pa', 'TV107', 'Sai Gon', 'Ha Noi', '06:30', '08:40', 1380000
    UNION ALL SELECT 'Sa Pa', 'TV108', 'Da Nang', 'Ha Noi', '14:00', '15:20', 990000
    UNION ALL SELECT 'Da Lat', 'TV109', 'Ha Noi', 'Da Lat', '09:00', '10:50', 1290000
    UNION ALL SELECT 'Da Lat', 'TV110', 'Sai Gon', 'Da Lat', '15:15', '16:10', 850000
    UNION ALL SELECT 'Ha Long', 'TV111', 'Sai Gon', 'Hai Phong', '10:30', '12:35', 1560000
    UNION ALL SELECT 'Ha Long', 'TV112', 'Da Nang', 'Hai Phong', '17:10', '18:30', 1120000
    UNION ALL SELECT 'Da Nang', 'TV113', 'Sai Gon', 'Da Nang', '12:10', '13:35', 930000
    UNION ALL SELECT 'Phu Quoc', 'TV114', 'Ha Noi', 'Phu Quoc', '11:40', '13:50', 1690000
    UNION ALL SELECT 'Sai Gon', 'TV115', 'Ha Noi', 'Sai Gon', '08:10', '10:20', 1420000
    UNION ALL SELECT 'Ha Noi', 'TV116', 'Da Nang', 'Ha Noi', '10:15', '11:35', 980000
) f
JOIN places p ON p.name = f.city
LEFT JOIN flights existing ON existing.code = f.code
WHERE existing.id IS NULL
ORDER BY f.code;
