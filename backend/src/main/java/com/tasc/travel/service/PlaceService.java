package com.tasc.travel.service;

import com.tasc.travel.dto.PlaceResponse;
import com.tasc.travel.repository.PlaceRepository;
import java.util.List;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

@Service
public class PlaceService {
    private final PlaceRepository repository;

    public PlaceService(PlaceRepository repository) {
        this.repository = repository;
    }

    public List<PlaceResponse> getAllPlace() {
        return repository.findAll(Sort.by("id")).stream()
                .map(place -> new PlaceResponse(place.getId(), place.getName(),
                        place.getImageUrl(), place.getRating(), place.getHighlight(),
                        place.getStayArea(), place.getAirport()))
                .toList();
    }
}
