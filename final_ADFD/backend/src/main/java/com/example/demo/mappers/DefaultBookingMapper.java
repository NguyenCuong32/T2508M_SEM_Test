package com.example.demo.mappers;

import com.example.demo.dto.BookingResponse;
import com.example.demo.models.Booking;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
public class DefaultBookingMapper implements BookingMapper {

    @Override
    public BookingResponse toResponse(Booking booking) {
        return new BookingResponse(
                booking.getId(),
                booking.getPlaceId(),
                booking.getPlaceName(),
                booking.getPlaceImageUrl(),
                booking.getGuestName(),
                booking.getCheckInDate(),
                booking.getGuests(),
                booking.getTotalPrice(),
                booking.getCreatedAt()
        );
    }

    @Override
    public List<BookingResponse> toResponseList(List<Booking> bookings) {
        if (bookings == null || bookings.isEmpty()) {
            return List.of();
        }
        return bookings.stream()
                .map(this::toResponse)
                .toList();
    }
}
