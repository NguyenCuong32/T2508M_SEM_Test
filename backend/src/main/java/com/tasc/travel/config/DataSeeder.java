package com.tasc.travel.config;

import com.tasc.travel.model.Place;
import com.tasc.travel.repository.PlaceRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.util.List;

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

        List<Place> samplePlaces = List.of(
                new Place(
                        "Hoi An",
                        "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=800&q=80",
                        4.0,
                        "Hotels",
                        true
                ),
                new Place(
                        "Sai Gon",
                        "https://images.unsplash.com/photo-1583417319070-4a69db38a482?auto=format&fit=crop&w=800&q=80",
                        4.5,
                        "Hotels",
                        true
                ),
                new Place(
                        "Da Nang",
                        "https://images.unsplash.com/photo-1557750255-c76072a7aad1?auto=format&fit=crop&w=800&q=80",
                        4.7,
                        "Flights",
                        true,
                        "Vietnam Airlines",
                        "VN120",
                        "SGN",
                        "DAD",
                        "08:30",
                        "09:50",
                        "1h 20m",
                        "Economy",
                        18,
                        "7kg xách tay + 23kg ký gửi",
                        true,
                        true,
                        1450000L
                ),
                new Place(
                        "Ha Long",
                        "https://images.unsplash.com/photo-1528127269322-539801943592?auto=format&fit=crop&w=800&q=80",
                        4.8,
                        "Hotels",
                        true
                ),
                new Place(
                        "Sapa",
                        "https://images.unsplash.com/photo-1570366583862-f91883984fde?auto=format&fit=crop&w=800&q=80",
                        4.6,
                        "Flights",
                        false,
                        "Bamboo Airways",
                        "QH204",
                        "SGN",
                        "HAN",
                        "10:15",
                        "12:25",
                        "2h 10m",
                        "Business",
                        6,
                        "10kg xách tay + 30kg ký gửi",
                        false,
                        true,
                        2350000L
                ),
                new Place(
                        "Da Lat",
                        "https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=800&q=80",
                        4.5,
                        "Hotels",
                        true
                ),
                new Place(
                        "Phu Quoc",
                        "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80",
                        4.9,
                        "Flights",
                        true,
                        "Vietjet Air",
                        "VJ321",
                        "SGN",
                        "PQC",
                        "14:00",
                        "15:05",
                        "1h 05m",
                        "Economy",
                        12,
                        "7kg xách tay + 15kg ký gửi",
                        false,
                        false,
                        1150000L
                ),
                new Place(
                        "Nha Trang",
                        "https://images.unsplash.com/photo-1519046904884-53103b34b206?auto=format&fit=crop&w=800&q=80",
                        4.4,
                        "Hotels",
                        false
                )
        );

        placeRepository.saveAll(samplePlaces);
    }
}
