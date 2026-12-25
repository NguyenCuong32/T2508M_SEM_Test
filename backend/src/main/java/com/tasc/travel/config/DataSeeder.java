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

        placeRepository.saveAll(List.of(
                new Place(
                        "Hoi An",
                        "Quang Nam, Vietnam",
                        "Ancient lantern-lit town along the Thu Bon River with yellow heritage facades and riverside cafes.",
                        "/images/hoi_an.png",
                        4.0,
                        "Hotels",
                        120.0,
                        true
                ),
                new Place(
                        "Sai Gon",
                        "Ho Chi Minh City, Vietnam",
                        "Vibrant metropolis blending historic French colonial architecture with modern skyscrapers and street food.",
                        "/images/sai_gon.png",
                        4.5,
                        "Flights",
                        145.0,
                        true
                ),
                new Place(
                        "Da Nang",
                        "Da Nang, Vietnam",
                        "Coastal city famous for My Khe Beach, Golden Bridge on Ba Na Hills, and Dragon Bridge night views.",
                        "/images/da_nang.png",
                        4.8,
                        "Flights",
                        135.0,
                        true
                ),
                new Place(
                        "Ha Long",
                        "Quang Ninh, Vietnam",
                        "UNESCO World Heritage bay featuring emerald waters and thousands of towering limestone islands.",
                        "/images/ha_long.png",
                        4.7,
                        "Hotels",
                        160.0,
                        false
                ),
                new Place(
                        "Sa Pa",
                        "Lao Cai, Vietnam",
                        "Misty mountain retreat overlooking Muong Hoa Valley terraced rice fields and Fansipan peak.",
                        "/images/sa_pa.png",
                        4.9,
                        "Hotels",
                        110.0,
                        false
                ),
                new Place(
                        "Ha Noi",
                        "Ha Noi, Vietnam",
                        "Thousand-year-old capital known for Hoan Kiem Lake, the Old Quarter, and rich culinary culture.",
                        "/images/ha_noi.png",
                        4.6,
                        "Flights",
                        130.0,
                        true
                ),
                new Place(
                        "Ninh Binh",
                        "Ninh Binh, Vietnam",
                        "Scenic river valleys of Trang An and Tam Coc surrounded by dramatic karst limestone cliffs.",
                        "/images/ninh_binh.png",
                        4.8,
                        "Hotels",
                        95.0,
                        false
                ),
                new Place(
                        "Phu Quoc",
                        "Kien Giang, Vietnam",
                        "Tropical island paradise with white sandy beaches, turquoise bays, and golden sunsets.",
                        "/images/phu_quoc.png",
                        4.9,
                        "Flights",
                        185.0,
                        true
                )
        ));
    }
}
