package com.tasc.travel.place.model;

import java.util.List;

public record Place(
        String id,
        String name,
        String location,
        String description,
        String imagePath,
        List<String> categories
) {
    public Place {
        categories = List.copyOf(categories);
    }
}
