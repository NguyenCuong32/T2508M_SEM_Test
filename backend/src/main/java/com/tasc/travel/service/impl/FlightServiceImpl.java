package com.tasc.travel.service.impl;

import com.tasc.travel.model.Flight;
import com.tasc.travel.repository.FlightRepository;
import com.tasc.travel.service.FlightService;
import java.util.List;
import org.springframework.stereotype.Service;

/**
 * Default implementation of {@link FlightService}.
 */
@Service
public class FlightServiceImpl implements FlightService {

    private final FlightRepository flightRepository;

    public FlightServiceImpl(FlightRepository flightRepository) {
        this.flightRepository = flightRepository;
    }

    @Override
    public List<Flight> getAllFlights() {
        return flightRepository.findAll();
    }
}
