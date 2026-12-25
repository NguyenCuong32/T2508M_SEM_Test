package com.tasc.travel.service;

import com.tasc.travel.dto.PlaceResponse;
import java.util.List;

public interface PlaceService {

    List<PlaceResponse> getAllPlace();

    PlaceResponse getPlaceById(Long id);

    List<PlaceResponse> searchPlaces(String keyword);
}
