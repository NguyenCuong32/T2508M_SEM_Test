package com.tasc.travel.service;

import com.tasc.travel.model.Hotel;
import java.util.List;

/**
 * Service contract for managing hotels.
 */
public interface HotelService {

    /**
     * Retrieves all available hotels.
     *
     * @return list of {@link Hotel} records
     */
    List<Hotel> getAllHotels();
}
