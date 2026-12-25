package com.example.places.controller;

import com.example.places.model.Place;
import java.util.List;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/places")
@CrossOrigin(origins = "*")
public class PlaceController {

    private static final List<Place> PLACES = List.of(
            new Place(
                    1L,
                    "Hoi An",
                    "https://images.unsplash.com/photo-1528127269322-539801943592?auto=format&fit=crop&w=900&q=85",
                    4.0
            ),
            new Place(
                    2L,
                    "Sai Gon",
                    "https://images.unsplash.com/photo-1583417319070-4a69db38a482?auto=format&fit=crop&w=900&q=85",
                    4.5
            ),
            new Place(
                    3L,
                    "Da Nang",
                    "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?auto=format&fit=crop&w=900&q=85",
                    4.8
            ),
            new Place(
                    4L,
                    "Ha Long",
                    "https://images.unsplash.com/photo-1494783367193-149034c05e8f?auto=format&fit=crop&w=900&q=85",
                    4.7
            )
    );

    @GetMapping("/getAllPlace")
    public List<Place> getAllPlaces() {
        return PLACES;
    }
}
