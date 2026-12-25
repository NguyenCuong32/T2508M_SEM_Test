package com.tasc.travel.controller;

import com.tasc.travel.dto.PlaceDto;
import com.tasc.travel.service.PlaceService;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@CrossOrigin(origins = "*")
public class PlaceController {

    private final PlaceService placeService;

    public PlaceController(PlaceService placeService) {
        this.placeService = placeService;
    }

    @GetMapping({"/api/places/getAllPlace", "/getAllPlace"})
    public ResponseEntity<List<PlaceDto>> getAllPlace() {
        return ResponseEntity.ok(placeService.getAllPlace());
    }

    @GetMapping("/api/places/{id}")
    public ResponseEntity<PlaceDto> getPlaceById(@PathVariable Long id) {
        return ResponseEntity.ok(placeService.getPlaceById(id));
    }

    @GetMapping("/api/places/category/{category}")
    public ResponseEntity<List<PlaceDto>> getPlacesByCategory(@PathVariable String category) {
        return ResponseEntity.ok(placeService.getPlacesByCategory(category));
    }

    @GetMapping("/api/places/search")
    public ResponseEntity<List<PlaceDto>> searchPlaces(@RequestParam(required = false) String keyword) {
        return ResponseEntity.ok(placeService.searchPlaces(keyword));
    }

    @PatchMapping("/api/places/{id}/favorite")
    public ResponseEntity<PlaceDto> toggleFavorite(@PathVariable Long id) {
        return ResponseEntity.ok(placeService.toggleFavorite(id));
    }
}
