package com.example.demo.dto;

/**
 * Immutable API response DTO for a destination place.
 */
public record PlaceResponse(
        String id,
        String name,
        String imageUrl,
        double rating,
        String category,
        String location,
        String description,
        double price
) {
}
