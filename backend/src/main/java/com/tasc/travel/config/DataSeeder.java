package com.tasc.travel.config;

import com.tasc.travel.model.Flight;
import com.tasc.travel.model.Hotel;
import com.tasc.travel.model.Place;
import com.tasc.travel.repository.FlightRepository;
import com.tasc.travel.repository.HotelRepository;
import com.tasc.travel.repository.PlaceRepository;
import java.util.List;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * Seeds initial Vietnamese travel destinations, hotels, and flights
 * into the H2 database on startup.
 */
@Configuration
public class DataSeeder {

    @Bean
    public CommandLineRunner seedData(
            PlaceRepository placeRepository,
            HotelRepository hotelRepository,
            FlightRepository flightRepository
    ) {
        return args -> {
            if (placeRepository.count() == 0) {
                placeRepository.saveAll(List.of(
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
                ));
            }

            if (hotelRepository.count() == 0) {
                hotelRepository.saveAll(List.of(
                        new Hotel(
                                "Anantara Hoi An Resort",
                                "Hoi An",
                                "https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=800&q=80",
                                4.8,
                                145.0,
                                "Pool • Free Wi-Fi • River View"
                        ),
                        new Hotel(
                                "InterContinental Danang Sun Peninsula",
                                "Da Nang",
                                "https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=800&q=80",
                                4.9,
                                260.0,
                                "Private Beach • Spa • Breakfast"
                        ),
                        new Hotel(
                                "JW Marriott Phu Quoc Emerald Bay",
                                "Phu Quoc",
                                "https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=800&q=80",
                                4.9,
                                230.0,
                                "Ocean View • Infinity Pool • Gym"
                        ),
                        new Hotel(
                                "Dalat Palace Heritage Hotel",
                                "Da Lat",
                                "https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?auto=format&fit=crop&w=800&q=80",
                                4.7,
                                120.0,
                                "Garden View • Breakfast • Fireplace"
                        ),
                        new Hotel(
                                "The Reverie Saigon",
                                "Sai Gon",
                                "https://images.unsplash.com/photo-1564501049412-61c2a3083791?auto=format&fit=crop&w=800&q=80",
                                4.8,
                                210.0,
                                "City Center • Rooftop Pool • Spa"
                        )
                ));
            }

            if (flightRepository.count() == 0) {
                flightRepository.saveAll(List.of(
                        new Flight(
                                "Vietnam Airlines",
                                "VN 213",
                                "Ha Noi (HAN)",
                                "Sai Gon (SGN)",
                                "08:00",
                                "10:15",
                                "2h 15m",
                                95.0
                        ),
                        new Flight(
                                "Bamboo Airways",
                                "QH 103",
                                "Ha Noi (HAN)",
                                "Da Nang (DAD)",
                                "09:30",
                                "10:50",
                                "1h 20m",
                                68.0
                        ),
                        new Flight(
                                "Vietjet Air",
                                "VJ 325",
                                "Sai Gon (SGN)",
                                "Phu Quoc (PQC)",
                                "11:15",
                                "12:15",
                                "1h 00m",
                                54.0
                        ),
                        new Flight(
                                "Vietnam Airlines",
                                "VN 1384",
                                "Sai Gon (SGN)",
                                "Da Lat (DLI)",
                                "14:20",
                                "15:15",
                                "0h 55m",
                                62.0
                        ),
                        new Flight(
                                "Bamboo Airways",
                                "QH 1521",
                                "Da Nang (DAD)",
                                "Phu Quoc (PQC)",
                                "16:40",
                                "18:30",
                                "1h 50m",
                                84.0
                        )
                ));
            }
        };
    }
}
