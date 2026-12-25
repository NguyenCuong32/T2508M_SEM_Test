package com.example.demo.services;

import com.example.demo.dto.PlaceResponse;

import java.util.List;

/**
 * Service contract for place operations.
 */
public interface PlaceService {
    List<PlaceResponse> getAllPlaces();

    List<PlaceResponse> searchPlaces(String category, String keyword);

    PlaceResponse getPlaceById(String id);
}
