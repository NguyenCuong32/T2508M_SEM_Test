package com.example.demo.mappers;

import com.example.demo.dto.PlaceResponse;
import com.example.demo.models.Place;

import java.util.List;

/**
 * Abstraction for mapping Place domain entities to API response DTOs.
 */
public interface PlaceMapper {
    PlaceResponse toResponse(Place place);

    List<PlaceResponse> toResponseList(List<Place> places);
}
