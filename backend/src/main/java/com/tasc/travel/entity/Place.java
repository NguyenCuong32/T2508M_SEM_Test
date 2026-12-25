package com.tasc.travel.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;

@Entity
public class Place {
    @Id
    private Long id;

    @Column(nullable = false)
    private String name;

    @Column(nullable = false)
    private String imageUrl;

    @Column(nullable = false)
    private double rating;

    @Column(nullable = false)
    private String highlight;

    @Column(nullable = false)
    private String stayArea;

    @Column(nullable = false)
    private String airport;

    public String getHighlight() {
        return highlight;
    }

    public String getStayArea() {
        return stayArea;
    }

    public String getAirport() {
        return airport;
    }

    protected Place() {}

    public Long getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public double getRating() {
        return rating;
    }
}
