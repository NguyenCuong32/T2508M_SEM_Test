package com.tasc.travel.dto;

import com.tasc.travel.entity.Place;

public class PlaceDto {

    private Long id;
    private String name;
    private String location;
    private String imageUrl;
    private Double rating;
    private String category;
    private Double price;
    private String description;
    private Boolean isFavorite;

    public PlaceDto() {
    }

    public PlaceDto(
            Long id,
            String name,
            String location,
            String imageUrl,
            Double rating,
            String category,
            Double price,
            String description,
            Boolean isFavorite) {
        this.id = id;
        this.name = name;
        this.location = location;
        this.imageUrl = imageUrl;
        this.rating = rating;
        this.category = category;
        this.price = price;
        this.description = description;
        this.isFavorite = isFavorite;
    }

    public static PlaceDto fromEntity(Place place) {
        return new PlaceDto(
                place.getId(),
                place.getName(),
                place.getLocation(),
                place.getImageUrl(),
                place.getRating(),
                place.getCategory(),
                place.getPrice(),
                place.getDescription(),
                place.getIsFavorite());
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public Double getRating() {
        return rating;
    }

    public void setRating(Double rating) {
        this.rating = rating;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public Double getPrice() {
        return price;
    }

    public void setPrice(Double price) {
        this.price = price;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Boolean getIsFavorite() {
        return isFavorite;
    }

    public void setIsFavorite(Boolean isFavorite) {
        this.isFavorite = isFavorite;
    }
}
