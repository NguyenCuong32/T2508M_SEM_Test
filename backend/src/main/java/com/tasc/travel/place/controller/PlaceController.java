package com.tasc.travel.place.controller;

import com.tasc.travel.place.model.Place;
import com.tasc.travel.place.service.PlaceCatalog;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/places")
public class PlaceController {

    private final PlaceCatalog catalog;

    public PlaceController(PlaceCatalog catalog) {
        this.catalog = catalog;
    }

    @GetMapping("/getAllPlace")
    public List<Place> getAllPlace() {
        return catalog.findAll();
    }
}
