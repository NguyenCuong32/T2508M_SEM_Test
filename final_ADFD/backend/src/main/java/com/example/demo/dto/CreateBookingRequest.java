package com.example.demo.dto;

/**
 * Request payload for creating a new booking.
 */
public record CreateBookingRequest(
        String placeId,
        String guestName,
        String checkInDate,
        int guests
) {
}
