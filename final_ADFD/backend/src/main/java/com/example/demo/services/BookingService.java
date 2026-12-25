package com.example.demo.services;

import com.example.demo.dto.BookingResponse;
import com.example.demo.dto.CreateBookingRequest;

import java.util.List;

/**
 * Service contract for booking operations.
 */
public interface BookingService {
    List<BookingResponse> getAllBookings();

    BookingResponse createBooking(CreateBookingRequest request);

    void cancelBooking(String id);
}
