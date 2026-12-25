package com.example.demo.repositories;

import com.example.demo.models.Booking;

import java.util.List;
import java.util.Optional;

/**
 * Read-only repository abstraction for bookings (ISP).
 */
public interface BookingReadRepository {
    List<Booking> findAll();

    Optional<Booking> findById(String id);
}
