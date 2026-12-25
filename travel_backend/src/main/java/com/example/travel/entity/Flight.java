package com.example.travel.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "flights")
public class Flight {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    @Column(nullable = false, unique = true)
    private String code;
    private String origin;
    private String arrivalCity;
    private String departure;
    private String arrival;
    private int price;

    public Long getId() { return id; }
    public String getCode() { return code; }
    public String getOrigin() { return origin; }
    public String getArrivalCity() { return arrivalCity; }
    public String getDeparture() { return departure; }
    public String getArrival() { return arrival; }
    public int getPrice() { return price; }
}
