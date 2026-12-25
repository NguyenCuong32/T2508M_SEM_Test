package com.tasc.travel.controller;

import com.tasc.travel.model.Place;
import com.tasc.travel.service.PlaceService;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * REST controller exposing travel destination endpoints.
 */
@RestController
@RequestMapping("/api/places")
@CrossOrigin(origins = "*")
public class PlaceController {

    private final PlaceService placeService;

    public PlaceController(PlaceService placeService) {
        this.placeService = placeService;
    }

    /**
     * Returns the complete list of popular destinations.
     *
     * @return HTTP 200 OK with JSON array of {@link Place}
     */
    @GetMapping("/getAllPlace")
    public ResponseEntity<List<Place>> getAllPlace() {
        List<Place> places = placeService.getAllPlaces();
        return ResponseEntity.ok(places);
    }
}
