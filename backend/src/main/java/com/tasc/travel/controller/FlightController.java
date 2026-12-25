package com.tasc.travel.controller;

import com.tasc.travel.model.Flight;
import com.tasc.travel.service.FlightService;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * REST controller exposing flight endpoints.
 */
@RestController
@RequestMapping("/api/flights")
@CrossOrigin(origins = "*")
public class FlightController {

    private final FlightService flightService;

    public FlightController(FlightService flightService) {
        this.flightService = flightService;
    }

    /**
     * Returns all available flights.
     *
     * @return HTTP 200 OK with JSON array of {@link Flight}
     */
    @GetMapping("/getAllFlight")
    public ResponseEntity<List<Flight>> getAllFlight() {
        List<Flight> flights = flightService.getAllFlights();
        return ResponseEntity.ok(flights);
    }
}
