package com.tasc.travel.service;

import com.tasc.travel.dto.PlaceDto;
import java.util.List;

public interface PlaceService {

    List<PlaceDto> getAllPlace();

    PlaceDto getPlaceById(Long id);

    List<PlaceDto> getPlacesByCategory(String category);

    List<PlaceDto> searchPlaces(String keyword);

    PlaceDto toggleFavorite(Long id);
}
