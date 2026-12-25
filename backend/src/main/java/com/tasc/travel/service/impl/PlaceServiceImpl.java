package com.tasc.travel.service.impl;

import com.tasc.travel.dto.PlaceResponse;
import com.tasc.travel.entity.Place;
import com.tasc.travel.exception.ResourceNotFoundException;
import com.tasc.travel.repository.PlaceRepository;
import com.tasc.travel.service.PlaceService;
import java.util.List;
import org.springframework.stereotype.Service;

@Service
public class PlaceServiceImpl implements PlaceService {

    private final PlaceRepository placeRepository;

    public PlaceServiceImpl(PlaceRepository placeRepository) {
        this.placeRepository = placeRepository;
    }

    @Override
    public List<PlaceResponse> getAllPlace() {
        return placeRepository.findAllByOrderByIdAsc()
                .stream()
                .map(this::toResponse)
                .toList();
    }

    @Override
    public PlaceResponse getPlaceById(Long id) {
        Place place = placeRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Place not found with id: " + id));
        return toResponse(place);
    }

    @Override
    public List<PlaceResponse> searchPlaces(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return getAllPlace();
        }
        String trimmed = keyword.trim();
        return placeRepository
                .findByNameContainingIgnoreCaseOrLocationContainingIgnoreCaseOrderByIdAsc(
                        trimmed,
                        trimmed
                )
                .stream()
                .map(this::toResponse)
                .toList();
    }

    private PlaceResponse toResponse(Place place) {
        return new PlaceResponse(
                place.getId(),
                place.getName(),
                place.getLocation(),
                place.getDescription(),
                place.getImageUrl(),
                place.getRating(),
                place.getCategory(),
                place.getPrice(),
                place.getFavorite()
        );
    }
}
