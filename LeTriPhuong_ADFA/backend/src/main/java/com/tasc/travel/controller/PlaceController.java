package com.tasc.travel.controller;

import com.tasc.travel.entity.Place;
import com.tasc.travel.service.PlaceService;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/places")
public class PlaceController {

    private final PlaceService placeService;

    public PlaceController(PlaceService placeService) {
        this.placeService = placeService;
    }

    @GetMapping("/getAllPlace")
    public List<Place> getAllPlace() {
        return placeService.getAllPlace();
    }
}
