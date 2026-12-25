package com.tasc.travel.controller;

import com.tasc.travel.entity.Flight;
import com.tasc.travel.service.FlightService;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/flights")
public class FlightController {

    private final FlightService flightService;

    public FlightController(FlightService flightService) {
        this.flightService = flightService;
    }

    @GetMapping("/getAllFlight")
    public List<Flight> getAllFlight() {
        return flightService.getAllFlight();
    }
}
