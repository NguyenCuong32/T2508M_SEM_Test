package com.example.demo.services;

import com.example.demo.dto.PlaceResponse;
import com.example.demo.exception.ResourceNotFoundException;
import com.example.demo.mappers.PlaceMapper;
import com.example.demo.models.Place;
import com.example.demo.repositories.PlaceReadRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PlaceServiceImpl implements PlaceService {

    private final PlaceReadRepository placeReadRepository;
    private final PlaceMapper placeMapper;

    public PlaceServiceImpl(PlaceReadRepository placeReadRepository, PlaceMapper placeMapper) {
        this.placeReadRepository = placeReadRepository;
        this.placeMapper = placeMapper;
    }

    @Override
    public List<PlaceResponse> getAllPlaces() {
        return placeMapper.toResponseList(placeReadRepository.findAll());
    }

    @Override
    public List<PlaceResponse> searchPlaces(String category, String keyword) {
        String normalizedCategory = category == null ? "" : category.trim().toLowerCase();
        String normalizedKeyword = keyword == null ? "" : keyword.trim().toLowerCase();

        List<Place> filtered = placeReadRepository.findAll().stream()
                .filter(place -> matchesCategory(place, normalizedCategory))
                .filter(place -> matchesKeyword(place, normalizedKeyword))
                .toList();

        return placeMapper.toResponseList(filtered);
    }

    @Override
    public PlaceResponse getPlaceById(String id) {
        Place place = placeReadRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Place not found with id: " + id));
        return placeMapper.toResponse(place);
    }

    private boolean matchesCategory(Place place, String normalizedCategory) {
        if (normalizedCategory.isEmpty() || "all".equals(normalizedCategory)) {
            return true;
        }
        return place.getCategory() != null
                && place.getCategory().equalsIgnoreCase(normalizedCategory);
    }

    private boolean matchesKeyword(Place place, String normalizedKeyword) {
        if (normalizedKeyword.isEmpty()) {
            return true;
        }
        boolean inName = place.getName() != null
                && place.getName().toLowerCase().contains(normalizedKeyword);
        boolean inLocation = place.getLocation() != null
                && place.getLocation().toLowerCase().contains(normalizedKeyword);
        return inName || inLocation;
    }
}
