INSERT INTO places (name, rating, image_url) VALUES
    ('Hoi An', 4.0, '/images/hoi-an.png'),
    ('Sai Gon', 4.5, '/images/sai-gon.png'),
    ('Ha Noi', 4.7, '/images/ha-noi.png'),
    ('Da Nang', 4.6, '/images/da-nang.png'),
    ('Da Lat', 4.4, '/images/da-lat.png'),
    ('Phu Quoc', 4.8, '/images/phu-quoc.png');

INSERT INTO hotels (name, city, stars, price_per_night) VALUES
    ('Lantern Riverside', 'Hoi An', 4, 1200000),
    ('Saigon Skyline Suites', 'Sai Gon', 5, 2300000),
    ('Old Quarter House', 'Ha Noi', 3, 750000),
    ('Coral Bay Resort', 'Phu Quoc', 5, 3100000);

INSERT INTO flights (airline, origin, destination, departure_time, price) VALUES
    ('TASC Air', 'Ha Noi', 'Da Nang', '06:30', 950000),
    ('Lotus Wings', 'Sai Gon', 'Phu Quoc', '09:15', 1100000),
    ('TASC Air', 'Da Nang', 'Sai Gon', '13:45', 1250000),
    ('Blue Heron', 'Sai Gon', 'Da Lat', '17:20', 800000);
