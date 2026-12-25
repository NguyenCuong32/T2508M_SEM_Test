package com.example.travel.entity;

import jakarta.persistence.FetchType;
import org.hibernate.annotations.Fetch;
import org.hibernate.annotations.FetchMode;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.OneToMany;
import jakarta.persistence.OrderBy;
import java.util.List;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "places")
public class Place {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 100)
    private String name;

    @Column(nullable = false)
    private String image;

    @Column(nullable = false)
    private double rating;

    @Column(name = "is_favorite", nullable = false)
    private boolean favorite;

    @OneToMany(fetch = FetchType.EAGER)
    @JoinColumn(name = "place_id")
    @OrderBy("id")
    @Fetch(FetchMode.SUBSELECT)
    private List<Hotel> hotels;

    public List<Hotel> getHotels() { return hotels; }

    @OneToMany(fetch = FetchType.EAGER)
    @JoinColumn(name = "place_id")
    @OrderBy("id")
    @Fetch(FetchMode.SUBSELECT)
    private List<Flight> flights;

    public List<Flight> getFlights() { return flights; }

    public Long getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getImage() {
        return image;
    }

    public double getRating() {
        return rating;
    }

    public boolean isFavorite() {
        return favorite;
    }
}
