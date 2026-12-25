package com.example.demo.repositories;

import com.example.demo.models.Booking;

/**
 * Write-only repository abstraction for bookings (ISP).
 */
public interface BookingWriteRepository {
    Booking save(Booking booking);

    boolean deleteById(String id);
}
