package com.example.travel.entity;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "flight_bookings")
public class FlightBooking {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    @Column(unique = true, nullable = false, length = 64)
    private String requestId;
    @ManyToOne(optional = false)
    private Flight flight;
    @Column(nullable = false)
    private LocalDate travelDate;
    private int passengers;
    private long total;

    protected FlightBooking() {}

    public FlightBooking(String requestId, Flight flight, LocalDate travelDate, int passengers) {
        this.requestId = requestId;
        this.flight = flight;
        this.travelDate = travelDate;
        this.passengers = passengers;
        this.total = (long) flight.getPrice() * passengers;
    }

    public Long getId() { return id; }
    public Flight getFlight() { return flight; }
    public LocalDate getTravelDate() { return travelDate; }
    public int getPassengers() { return passengers; }
    public long getTotal() { return total; }
}
