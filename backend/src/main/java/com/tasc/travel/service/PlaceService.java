package com.tasc.travel.service;

import com.tasc.travel.model.Place;
import java.util.List;

/**
 * Service contract for place operations.
 */
public interface PlaceService {

    /**
     * Retrieves all popular destinations.
     *
     * @return list of available places
     */
    List<Place> getAllPlace();
}
