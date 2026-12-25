package com.example.demo.services;

import com.example.demo.dto.BookingResponse;
import com.example.demo.dto.CreateBookingRequest;
import com.example.demo.exception.BadRequestException;
import com.example.demo.exception.ResourceNotFoundException;
import com.example.demo.mappers.BookingMapper;
import com.example.demo.models.Booking;
import com.example.demo.models.Place;
import com.example.demo.repositories.BookingReadRepository;
import com.example.demo.repositories.BookingWriteRepository;
import com.example.demo.repositories.PlaceReadRepository;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

@Service
public class BookingServiceImpl implements BookingService {

    private final BookingReadRepository bookingReadRepository;
    private final BookingWriteRepository bookingWriteRepository;
    private final PlaceReadRepository placeReadRepository;
    private final BookingMapper bookingMapper;

    public BookingServiceImpl(
            BookingReadRepository bookingReadRepository,
            BookingWriteRepository bookingWriteRepository,
            PlaceReadRepository placeReadRepository,
            BookingMapper bookingMapper
    ) {
        this.bookingReadRepository = bookingReadRepository;
        this.bookingWriteRepository = bookingWriteRepository;
        this.placeReadRepository = placeReadRepository;
        this.bookingMapper = bookingMapper;
    }

    @Override
    public List<BookingResponse> getAllBookings() {
        return bookingMapper.toResponseList(bookingReadRepository.findAll());
    }

    @Override
    public BookingResponse createBooking(CreateBookingRequest request) {
        validateRequest(request);

        Place place = placeReadRepository.findById(request.placeId())
                .orElseThrow(() -> new ResourceNotFoundException("Place not found with id: " + request.placeId()));

        double totalPrice = place.getPrice() * request.guests();
        Booking booking = new Booking(
                UUID.randomUUID().toString(),
                place.getId(),
                place.getName(),
                place.getImageUrl(),
                request.guestName().trim(),
                request.checkInDate().trim(),
                request.guests(),
                totalPrice,
                Instant.now().toString()
        );

        Booking saved = bookingWriteRepository.save(booking);
        return bookingMapper.toResponse(saved);
    }

    @Override
    public void cancelBooking(String id) {
        boolean removed = bookingWriteRepository.deleteById(id);
        if (!removed) {
            throw new ResourceNotFoundException("Booking not found with id: " + id);
        }
    }

    private void validateRequest(CreateBookingRequest request) {
        if (request == null) {
            throw new BadRequestException("Booking request body is required");
        }
        if (request.placeId() == null || request.placeId().isBlank()) {
            throw new BadRequestException("Place id is required");
        }
        if (request.guestName() == null || request.guestName().isBlank()) {
            throw new BadRequestException("Guest name is required");
        }
        if (request.checkInDate() == null || request.checkInDate().isBlank()) {
            throw new BadRequestException("Check-in date is required");
        }
        if (request.guests() < 1) {
            throw new BadRequestException("Guests must be at least 1");
        }
    }
}
