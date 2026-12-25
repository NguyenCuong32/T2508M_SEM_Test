package com.tasc.travel.service;

import com.tasc.travel.entity.Flight;
import com.tasc.travel.repository.FlightRepository;
import java.util.List;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

@Service
public class FlightService {

    private final FlightRepository flightRepository;

    public FlightService(FlightRepository flightRepository) {
        this.flightRepository = flightRepository;
    }

    public List<Flight> getAllFlight() {
        return flightRepository.findAll(Sort.by("id"));
    }
}
