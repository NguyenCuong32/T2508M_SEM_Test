package com.tasc.travel.controller;

import com.tasc.travel.dto.PlaceResponse;
import com.tasc.travel.service.PlaceService;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/places")
public class PlaceController {
    private final PlaceService service;

    public PlaceController(PlaceService service) {
        this.service = service;
    }

    @GetMapping("/getAllPlace")
    public List<PlaceResponse> getAllPlace() {
        return service.getAllPlace();
    }
}
