package com.example.travel.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "hotels")
public class Hotel {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    @Column(nullable = false)
    private String name;
    @Column(nullable = false)
    private String room;
    private double rating;
    private int price;

    public Long getId() { return id; }
    public String getName() { return name; }
    public String getRoom() { return room; }
    public double getRating() { return rating; }
    public int getPrice() { return price; }
}
