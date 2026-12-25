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

