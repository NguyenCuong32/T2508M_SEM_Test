package com.example.demo.repositories;

import com.example.demo.models.Place;

import java.util.List;
import java.util.Optional;

/**
 * Read-only repository abstraction for destinations (ISP).
 */
public interface PlaceReadRepository {
    List<Place> findAll();

    Optional<Place> findById(String id);
}
