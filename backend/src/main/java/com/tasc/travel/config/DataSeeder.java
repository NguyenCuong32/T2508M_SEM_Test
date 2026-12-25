package com.tasc.travel.config;

import com.tasc.travel.model.Place;
import com.tasc.travel.repository.PlaceRepository;
import java.util.List;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * Seeds initial Vietnamese travel destinations into the H2 database on startup.
 */
@Configuration
public class DataSeeder {

    @Bean
    public CommandLineRunner seedPlaces(PlaceRepository placeRepository) {
        return args -> {
            if (placeRepository.count() > 0) {
                return;
            }

            List<Place> samplePlaces = List.of(
                    new Place(
                            "Hoi An",
                            "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=800&q=80",
                            4.0,
                            true
                    ),
                    new Place(
                            "Sai Gon",
                            "https://images.unsplash.com/photo-1583417319070-4a69db38a482?auto=format&fit=crop&w=800&q=80",
                            4.5,
                            true
                    ),
                    new Place(
                            "Da Nang",
                            "https://images.unsplash.com/photo-1555921015-5532091f6026?auto=format&fit=crop&w=800&q=80",
                            4.8,
                            true
                    ),
                    new Place(
                            "Ha Long",
                            "https://images.unsplash.com/photo-1528127269322-539801943592?auto=format&fit=crop&w=800&q=80",
                            4.7,
                            true
                    ),
                    new Place(
                            "Da Lat",
                            "https://images.unsplash.com/photo-1509030450996-dd1a26dda07a?auto=format&fit=crop&w=800&q=80",
                            4.6,
                            false
                    ),
                    new Place(
                            "Phu Quoc",
                            "https://images.unsplash.com/photo-1537956965359-7573183d1f57?auto=format&fit=crop&w=800&q=80",
                            4.9,
                            true
                    )
            );

            placeRepository.saveAll(samplePlaces);
        };
    }
}
