package com.example.demo.mappers;

import com.example.demo.dto.PlaceResponse;
import com.example.demo.models.Place;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
public class DefaultPlaceMapper implements PlaceMapper {

    @Override
    public PlaceResponse toResponse(Place place) {
        return new PlaceResponse(
                place.getId(),
                place.getName(),
                place.getImageUrl(),
                place.getRating(),
                place.getCategory(),
                place.getLocation(),
                place.getDescription(),
                place.getPrice()
        );
    }

    @Override
    public List<PlaceResponse> toResponseList(List<Place> places) {
        if (places == null || places.isEmpty()) {
            return List.of();
        }
        return places.stream()
                .map(this::toResponse)
                .toList();
    }
}
