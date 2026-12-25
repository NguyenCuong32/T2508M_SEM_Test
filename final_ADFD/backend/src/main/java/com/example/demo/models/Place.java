package com.example.demo.models;

import java.util.Objects;

/**
 * Domain entity representing a travel destination.
 */
public class Place {
    private String id;
    private String name;
    private String imageUrl;
    private double rating;
    private String category;
    private String location;
    private String description;
    private double price;

    public Place() {
    }

    public Place(String id, String name, String imageUrl, double rating) {
        this(id, name, imageUrl, rating, "All", "Vietnam", "", 99.0);
    }

    public Place(String id, String name, String imageUrl, double rating, String category) {
        this(id, name, imageUrl, rating, category, "Vietnam", "", 99.0);
    }

    public Place(
            String id,
            String name,
            String imageUrl,
            double rating,
            String category,
            String location,
            String description,
            double price
    ) {
        this.id = id;
        this.name = name;
        this.imageUrl = imageUrl;
        this.rating = rating;
        this.category = category;
        this.location = location;
        this.description = description;
        this.price = price;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public double getRating() {
        return rating;
    }

    public void setRating(double rating) {
        this.rating = rating;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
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

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof Place place)) {
            return false;
        }
        return Double.compare(place.rating, rating) == 0
                && Double.compare(place.price, price) == 0
                && Objects.equals(id, place.id)
                && Objects.equals(name, place.name)
                && Objects.equals(imageUrl, place.imageUrl)
                && Objects.equals(category, place.category)
                && Objects.equals(location, place.location)
                && Objects.equals(description, place.description);
    }

    @Override
    public int hashCode() {
        return Objects.hash(id, name, imageUrl, rating, category, location, description, price);
    }

    @Override
    public String toString() {
        return "Place{"
                + "id='" + id + '\''
                + ", name='" + name + '\''
                + ", imageUrl='" + imageUrl + '\''
                + ", rating=" + rating
                + ", category='" + category + '\''
                + ", location='" + location + '\''
                + ", description='" + description + '\''
                + ", price=" + price
                + '}';
    }
}
