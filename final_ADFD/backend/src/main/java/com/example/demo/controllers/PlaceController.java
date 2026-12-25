package com.example.demo.controllers;

import com.example.demo.dto.PlaceResponse;
import com.example.demo.services.PlaceService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/places")
public class PlaceController {

    private final PlaceService placeService;

    public PlaceController(PlaceService placeService) {
        this.placeService = placeService;
    }

    // Task 2: Create api get all place : getAllPlace
    @GetMapping("/getAllPlace")
    public ResponseEntity<List<PlaceResponse>> getAllPlace() {
        return ResponseEntity.ok(placeService.getAllPlaces());
    }

    @GetMapping("/search")
    public ResponseEntity<List<PlaceResponse>> searchPlaces(
            @RequestParam(value = "category", required = false) String category,
            @RequestParam(value = "keyword", required = false) String keyword
    ) {
        return ResponseEntity.ok(placeService.searchPlaces(category, keyword));
    }

    @GetMapping("/{id}")
    public ResponseEntity<PlaceResponse> getPlaceById(@PathVariable("id") String id) {
        return ResponseEntity.ok(placeService.getPlaceById(id));
    }
}
