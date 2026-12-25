package com.tasc.travel.service;

import com.tasc.travel.model.Place;
import java.util.List;

/**
 * Service contract for managing travel destinations.
 */
public interface PlaceService {

    /**
     * Retrieves all travel destinations.
     *
     * @return list of all {@link Place} records
     */
    List<Place> getAllPlaces();
}
