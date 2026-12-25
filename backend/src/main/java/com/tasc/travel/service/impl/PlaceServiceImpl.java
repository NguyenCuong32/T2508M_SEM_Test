package com.tasc.travel.service.impl;

import com.tasc.travel.model.Place;
import com.tasc.travel.repository.PlaceRepository;
import com.tasc.travel.service.PlaceService;
import java.util.List;
import org.springframework.stereotype.Service;

/**
 * Default implementation of {@link PlaceService}.
 */
@Service
public class PlaceServiceImpl implements PlaceService {

    private final PlaceRepository placeRepository;

    public PlaceServiceImpl(PlaceRepository placeRepository) {
        this.placeRepository = placeRepository;
    }

    @Override
    public List<Place> getAllPlaces() {
        return placeRepository.findAll();
    }
}
