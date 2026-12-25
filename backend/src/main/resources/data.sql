DELETE FROM places WHERE name IN ('Ha Long Bay', 'Kyoto', 'Bali');

INSERT INTO places (name, country, rating, image_url, is_favorite) VALUES
('Hoi An', 'Vietnam', 4.9, 'https://images.unsplash.com/photo-1516483638261-f4dbaf036963?auto=format&fit=crop&w=900&q=85', false),
('Sai Gon', 'Vietnam', 4.7, 'https://images.unsplash.com/photo-1583417319070-4a69db38a482?auto=format&fit=crop&w=900&q=85', false),
('Da Nang', 'Vietnam', 4.8, 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=900&q=85', false),
('Da Lat', 'Vietnam', 4.8, 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=900&q=85', false),
('Hue', 'Vietnam', 4.7, 'https://images.unsplash.com/photo-1500534623283-312aade485b7?auto=format&fit=crop&w=900&q=85', false),
('Nha Trang', 'Vietnam', 4.8, 'https://images.unsplash.com/photo-1519046904884-53103b34b206?auto=format&fit=crop&w=900&q=85', false)
ON CONFLICT (name) DO NOTHING;
