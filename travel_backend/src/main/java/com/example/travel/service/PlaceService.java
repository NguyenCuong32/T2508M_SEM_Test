package com.example.travel.service;

import com.example.travel.entity.Place;
import com.example.travel.repository.PlaceRepository;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PlaceService {
    private final PlaceRepository repository;

    public PlaceService(PlaceRepository repository) {
        this.repository = repository;
    }

    public List<Place> getAllPlace() {
        return repository.findAll(Sort.by("id"));
    }
}
