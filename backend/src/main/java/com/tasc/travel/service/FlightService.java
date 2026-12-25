package com.tasc.travel.service;

import com.tasc.travel.model.Flight;
import java.util.List;

/**
 * Service contract for managing flights.
 */
public interface FlightService {

    /**
     * Retrieves all available flights.
     *
     * @return list of {@link Flight} records
     */
    List<Flight> getAllFlights();
}
