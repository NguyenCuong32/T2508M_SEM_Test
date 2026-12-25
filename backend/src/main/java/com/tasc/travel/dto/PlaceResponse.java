package com.tasc.travel.dto;

import com.fasterxml.jackson.annotation.JsonProperty;

public class PlaceResponse {

    private Long id;
    private String name;
    private String location;
    private String description;
    private String imageUrl;
    private Double rating;
    private String category;
    private Double price;

    @JsonProperty("isFavorite")
    private Boolean isFavorite;

    public PlaceResponse() {
    }

    public PlaceResponse(
            Long id,
            String name,
            String location,
            String description,
            String imageUrl,
            Double rating,
            String category,
            Double price,
            Boolean isFavorite
    ) {
        this.id = id;
        this.name = name;
        this.location = location;
        this.description = description;
        this.imageUrl = imageUrl;
        this.rating = rating;
        this.category = category;
        this.price = price;
        this.isFavorite = isFavorite;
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

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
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

    @JsonProperty("isFavorite")
    public Boolean getIsFavorite() {
        return isFavorite;
    }

    @JsonProperty("isFavorite")
    public void setIsFavorite(Boolean isFavorite) {
        this.isFavorite = isFavorite;
    }
}
