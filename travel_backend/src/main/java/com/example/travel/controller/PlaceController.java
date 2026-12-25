package com.example.travel.controller;

import com.example.travel.entity.Place;
import com.example.travel.service.PlaceService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/places")
public class PlaceController {
    private final PlaceService service;

    public PlaceController(PlaceService service) {
        this.service = service;
    }

    @GetMapping("/getAllPlace")
    public List<Place> getAllPlace() {
        return service.getAllPlace();
    }
}
