package com.tasc.travel.service;

import com.tasc.travel.entity.Place;
import com.tasc.travel.repository.PlaceRepository;
import java.util.List;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

@Service
public class PlaceService {

    private final PlaceRepository placeRepository;

    public PlaceService(PlaceRepository placeRepository) {
        this.placeRepository = placeRepository;
    }

    public List<Place> getAllPlace() {
        return placeRepository.findAll(Sort.by("id"));
    }
}
