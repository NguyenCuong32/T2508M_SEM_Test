package com.example.travel.entity;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

@Entity
@Table(name = "bookings")
public class Booking {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true, length = 64)
    private String requestId;
    @ManyToOne(optional = false)
    private Hotel hotel;
    private LocalDate checkIn;
    private LocalDate checkOut;
    private int guests;
    private int rooms;
    private long total;

    protected Booking() {}

    public Booking(String requestId, Hotel hotel, LocalDate checkIn, LocalDate checkOut, int guests) {
        this.requestId = requestId;
        this.hotel = hotel;
        this.checkIn = checkIn;
        this.checkOut = checkOut;
        this.guests = guests;
        this.rooms = (guests + 1) / 2;
        this.total = ChronoUnit.DAYS.between(checkIn, checkOut) * rooms * hotel.getPrice();
    }

    public Long getId() { return id; }
    public Hotel getHotel() { return hotel; }
    public LocalDate getCheckIn() { return checkIn; }
    public LocalDate getCheckOut() { return checkOut; }
    public int getGuests() { return guests; }
    public int getRooms() { return rooms; }
    public long getTotal() { return total; }
}
