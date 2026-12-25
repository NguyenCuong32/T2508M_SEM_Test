package com.tasc.travel.controller;

import com.tasc.travel.model.Place;
import com.tasc.travel.service.PlaceService;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * REST controller exposing place endpoints for the TASC mobile client.
 */
@RestController
@CrossOrigin(origins = "*")
public class PlaceController {

    private final PlaceService placeService;

    public PlaceController(PlaceService placeService) {
        this.placeService = placeService;
    }

    /**
     * Returns all popular destinations.
     * Supports both /getAllPlace and /api/places/getAllPlace routes.
     *
     * @return HTTP 200 containing the list of places
     */
    @GetMapping({"/getAllPlace", "/api/places/getAllPlace"})
    public ResponseEntity<List<Place>> getAllPlace() {
        return ResponseEntity.ok(placeService.getAllPlace());
    }
}
