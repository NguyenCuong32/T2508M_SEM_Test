package com.tasc.travel.service.impl;

import com.tasc.travel.dto.PlaceDto;
import com.tasc.travel.entity.Place;
import com.tasc.travel.exception.ResourceNotFoundException;
import com.tasc.travel.repository.PlaceRepository;
import com.tasc.travel.service.PlaceService;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class PlaceServiceImpl implements PlaceService {

    private final PlaceRepository placeRepository;

    public PlaceServiceImpl(PlaceRepository placeRepository) {
        this.placeRepository = placeRepository;
    }

    @Override
    public List<PlaceDto> getAllPlace() {
        return placeRepository.findAll().stream()
                .map(PlaceDto::fromEntity)
                .toList();
    }

    @Override
    public PlaceDto getPlaceById(Long id) {
        Place place = findPlaceOrThrow(id);
        return PlaceDto.fromEntity(place);
    }

    @Override
    public List<PlaceDto> getPlacesByCategory(String category) {
        if (category == null || category.isBlank() || category.equalsIgnoreCase("All")) {
            return getAllPlace();
        }
        return placeRepository.findByCategoryIgnoreCase(category).stream()
                .map(PlaceDto::fromEntity)
                .toList();
    }

    @Override
    public List<PlaceDto> searchPlaces(String keyword) {
        if (keyword == null || keyword.isBlank()) {
            return getAllPlace();
        }
        return placeRepository.findByNameContainingIgnoreCaseOrLocationContainingIgnoreCase(keyword, keyword).stream()
                .map(PlaceDto::fromEntity)
                .toList();
    }

    @Override
    @Transactional
    public PlaceDto toggleFavorite(Long id) {
        Place place = findPlaceOrThrow(id);
        place.setIsFavorite(!Boolean.TRUE.equals(place.getIsFavorite()));
        Place updated = placeRepository.save(place);
        return PlaceDto.fromEntity(updated);
    }

    private Place findPlaceOrThrow(Long id) {
        return placeRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Place not found with id: " + id));
    }
}
