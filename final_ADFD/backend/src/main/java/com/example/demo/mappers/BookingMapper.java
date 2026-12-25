package com.example.demo.mappers;

import com.example.demo.dto.BookingResponse;
import com.example.demo.models.Booking;

import java.util.List;

/**
 * Abstraction for mapping Booking entities to response DTOs.
 */
public interface BookingMapper {
    BookingResponse toResponse(Booking booking);

    List<BookingResponse> toResponseList(List<Booking> bookings);
}
