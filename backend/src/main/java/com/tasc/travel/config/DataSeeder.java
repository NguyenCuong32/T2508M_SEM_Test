package com.tasc.travel.config;

import com.tasc.travel.entity.Place;
import com.tasc.travel.repository.PlaceRepository;
import java.util.List;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataSeeder implements CommandLineRunner {

    private final PlaceRepository placeRepository;

    public DataSeeder(PlaceRepository placeRepository) {
        this.placeRepository = placeRepository;
    }

    @Override
    public void run(String... args) {
        if (placeRepository.count() > 0) {
            return;
        }

        List<Place> places = List.of(
                new Place(
                        null,
                        "Hoi An",
                        "Quang Nam, Vietnam",
                        "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=800&q=80",
                        4.0,
                        "Hotels",
                        120.0,
                        "Ancient town famous for lantern-lit streets, riverside cafes, and heritage architecture.",
                        true),
                new Place(
                        null,
                        "Sai Gon",
                        "Ho Chi Minh City, Vietnam",
                        "https://images.unsplash.com/photo-1583417319070-4a69db38a482?auto=format&fit=crop&w=800&q=80",
                        4.5,
                        "Flights",
                        180.0,
                        "Vibrant metropolis blending French colonial landmarks, modern skyscrapers, and street food.",
                        true),
                new Place(
                        null,
                        "Da Nang",
                        "Central Coast, Vietnam",
                        "https://images.unsplash.com/photo-1555400038-63f5ba517a47?auto=format&fit=crop&w=800&q=80",
                        4.7,
                        "Hotels",
                        150.0,
                        "Coastal city renowned for Golden Bridge, Dragon Bridge, and pristine sandy beaches.",
                        false),
                new Place(
                        null,
                        "Ha Long",
                        "Quang Ninh, Vietnam",
                        "https://images.unsplash.com/photo-1528127269322-539801943592?auto=format&fit=crop&w=800&q=80",
                        4.8,
                        "Flights",
                        210.0,
                        "UNESCO World Heritage bay featuring emerald waters and thousands of limestone islands.",
                        true),
                new Place(
                        null,
                        "Phu Quoc",
                        "Kien Giang, Vietnam",
                        "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80",
                        4.6,
                        "Hotels",
                        195.0,
                        "Tropical island paradise with white sand beaches, coral reefs, and sunset resorts.",
                        false),
                new Place(
                        null,
                        "Da Lat",
                        "Lam Dong, Vietnam",
                        "https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=800&q=80",
                        4.5,
                        "Hotels",
                        110.0,
                        "Misty highland city known for pine forests, flower gardens, and cool year-round weather.",
                        true),
                new Place(
                        null,
                        "Nha Trang",
                        "Khanh Hoa, Vietnam",
                        "https://images.unsplash.com/photo-1506929562872-bb421503ef21?auto=format&fit=crop&w=800&q=80",
                        4.4,
                        "Flights",
                        140.0,
                        "Bustling seaside resort city offering diving spots, island hopping, and coastal promenades.",
                        false),
                new Place(
                        null,
                        "Hue",
                        "Thua Thien Hue, Vietnam",
                        "https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?auto=format&fit=crop&w=800&q=80",
                        4.3,
                        "Hotels",
                        105.0,
                        "Historic imperial capital along the Perfume River with royal citadels and ancient pagodas.",
                        false));

        placeRepository.saveAll(places);
    }
}
