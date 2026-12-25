package com.tasc.travel.dto;

public record PlaceResponse(Long id, String name, String imageUrl, double rating,
        String highlight, String stayArea, String airport) {
}
