package com.example.demo.repositories;

import com.example.demo.models.Place;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class InMemoryPlaceRepository implements PlaceReadRepository {

    private static final List<Place> PLACES = List.of(
            new Place(
                    "1",
                    "Hoi An",
                    "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=600",
                    4.0,
                    "Hotels",
                    "Quang Nam, Vietnam",
                    "UNESCO-listed Ancient Town glowing with lanterns, historic shophouses, and riverside cafes.",
                    120.0
            ),
            new Place(
                    "2",
                    "Sai Gon",
                    "https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=600",
                    4.5,
                    "Flights",
                    "Ho Chi Minh City, Vietnam",
                    "Vibrant southern metropolis known for iconic landmarks, street food, and lively nightlife.",
                    150.0
            ),
            new Place(
                    "3",
                    "Da Nang",
                    "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=600&q=80",
                    4.8,
                    "Hotels",
                    "Central Coast, Vietnam",
                    "Coastal city famous for My Khe Beach, Marble Mountains, and scenic bridges.",
                    135.0
            ),
            new Place(
                    "4",
                    "Ha Long",
                    "https://images.unsplash.com/photo-1528127269322-539801943592?w=600",
                    4.9,
                    "Flights",
                    "Quang Ninh, Vietnam",
                    "Emerald waters dotted with thousands of towering limestone islands and overnight cruises.",
                    210.0
            ),
            new Place(
                    "5",
                    "Sapa",
                    "https://images.unsplash.com/photo-1504457047772-27faf1c00561?w=600",
                    4.7,
                    "Hotels",
                    "Lao Cai, Vietnam",
                    "Misty mountain retreat featuring terraced rice fields, trekking trails, and highland culture.",
                    95.0
            ),
            new Place(
                    "6",
                    "Phu Quoc",
                    "https://images.unsplash.com/photo-1540202404-a2f29016b523?w=600",
                    4.6,
                    "Flights",
                    "Kien Giang, Vietnam",
                    "Tropical pearl island offering white-sand beaches, clear sunsets, and seafood markets.",
                    180.0
            )
    );

    @Override
    public List<Place> findAll() {
        return List.copyOf(PLACES);
    }

    @Override
    public Optional<Place> findById(String id) {
        if (id == null) {
            return Optional.empty();
        }
        return PLACES.stream()
                .filter(place -> place.getId().equals(id))
                .findFirst();
    }
}
