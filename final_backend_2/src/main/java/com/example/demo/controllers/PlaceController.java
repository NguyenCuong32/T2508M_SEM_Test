package com.example.demo.controllers;

import com.example.demo.models.Place;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Arrays;
import java.util.List;

@RestController
@RequestMapping("/api/places")
@CrossOrigin(origins = "*") 
public class PlaceController {

    @GetMapping("/getAllPlace")
    public List<Place> getAllPlace() {
        return Arrays.asList(
            new Place("1", "Hoi An", "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=500", 4.0),
            new Place("2", "Sai Gon", "https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=500", 4.5),
            new Place("3", "Da Nang", "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=500", 4.8),
            new Place("4", "Ha Long", "https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=500", 4.9)
        );
    }
}