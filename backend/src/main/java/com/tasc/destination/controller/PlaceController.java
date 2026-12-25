package com.tasc.destination.controller;

import com.tasc.destination.entity.Place;
import com.tasc.destination.service.PlaceService;

import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@RestController
@RequestMapping("/api")
@CrossOrigin(origins = "*")
public class PlaceController {
    private final PlaceService placeService;

    public PlaceController(PlaceService placeService) {
        this.placeService = placeService;
    }

    @GetMapping({"/places", "/getAllPlace"})
    public List<Place> getAllPlace() {
        return placeService.getAllPlace();
    }

    @GetMapping("/places/{id}")
    public Place getPlace(@PathVariable Long id) {
        return placeService.getPlace(id);
    }

    @PostMapping("/places")
    public ResponseEntity<Place> createPlace(@RequestBody Place place) {
        return ResponseEntity.status(HttpStatus.CREATED).body(placeService.createPlace(place));
    }

    @PutMapping("/places/{id}")
    public Place updatePlace(@PathVariable Long id, @RequestBody Place place) {
        return placeService.updatePlace(id, place);
    }

    @PutMapping("/places/{id}/favorite")
    public Place updateFavorite(@PathVariable Long id, @RequestParam boolean favorite) {
        return placeService.updateFavorite(id, favorite);
    }

    @DeleteMapping("/places/{id}")
    public ResponseEntity<Void> deletePlace(@PathVariable Long id) {
        placeService.deletePlace(id);
        return ResponseEntity.noContent().build();
    }

}
