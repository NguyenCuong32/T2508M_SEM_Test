package com.tasc.travel.place.service;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.tasc.travel.place.model.Place;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.util.List;

@Service
public class PlaceCatalog {

    private final List<Place> places;

    public PlaceCatalog(ObjectMapper objectMapper) throws IOException {
        try (var input = new ClassPathResource("data/places.json").getInputStream()) {
            places = List.copyOf(objectMapper.readValue(input, new TypeReference<List<Place>>() {}));
        }
    }

    public List<Place> findAll() {
        return places;
    }
}
