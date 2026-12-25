package com.tasc.travel.config;

import com.tasc.travel.model.Place;
import com.tasc.travel.repository.PlaceRepository;
import jakarta.annotation.PostConstruct;
import java.util.List;
import org.springframework.stereotype.Component;

/**
 * Seeds initial popular destinations into the database before the HTTP server accepts traffic.
 */
@Component
public class DataInitializer {

    private final PlaceRepository placeRepository;

    public DataInitializer(PlaceRepository placeRepository) {
        this.placeRepository = placeRepository;
    }

    @PostConstruct
    public void seedPlaces() {
        if (placeRepository.count() > 0) {
            return;
        }

        placeRepository.saveAll(List.of(
            new Place(
                null,
                "Hoi An",
                "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=800&q=80",
                4.0,
                "Hotels",
                true
            ),
            new Place(
                null,
                "Sai Gon",
                "https://images.unsplash.com/photo-1583417319070-4a69db38a482?auto=format&fit=crop&w=800&q=80",
                4.5,
                "Flights",
                true
            ),
            new Place(
                null,
                "Da Nang",
                "https://images.unsplash.com/photo-1555921015-5532091f6026?auto=format&fit=crop&w=800&q=80",
                4.8,
                "Hotels",
                true
            ),
            new Place(
                null,
                "Ha Long",
                "https://images.unsplash.com/photo-1528127269322-539801943592?auto=format&fit=crop&w=800&q=80",
                4.7,
                "Flights",
                true
            ),
            new Place(
                null,
                "Nha Trang",
                "https://images.unsplash.com/photo-1537996194471-e657df975ab4?auto=format&fit=crop&w=800&q=80",
                4.6,
                "Hotels",
                false
            ),
            new Place(
                null,
                "Phu Quoc",
                "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80",
                4.9,
                "Flights",
                true
            )
        ));
    }
}
