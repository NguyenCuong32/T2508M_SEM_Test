package com.example.demo.dto;

/**
 * Immutable API response DTO for a booking record.
 */
public record BookingResponse(
        String id,
        String placeId,
        String placeName,
        String placeImageUrl,
        String guestName,
        String checkInDate,
        int guests,
        double totalPrice,
        String createdAt
) {
}
