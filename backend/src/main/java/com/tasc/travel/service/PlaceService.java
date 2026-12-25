package com.tasc.travel.service;

import com.tasc.travel.model.Place;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.List;

@Service
public class PlaceService {

    public List<Place> getAllPlace() {
        return Arrays.asList(
            new Place(1L, "Hoi An", "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=600", 4.0, true),
            new Place(2L, "Sai Gon", "https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=600", 4.5, true),
            new Place(3L, "Da Nang", "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=600", 4.8, false),
            new Place(4L, "Ha Long", "https://images.unsplash.com/photo-1528127269322-539801943592?w=600", 4.7, true),
            new Place(5L, "Ha Noi", "https://images.unsplash.com/photo-1509030450996-dd1a26dda07a?w=600", 4.6, false),
            new Place(6L, "Phu Quoc", "https://images.unsplash.com/photo-1589394815804-964ed0be2eb5?w=600", 4.9, true)
        );
    }
}
