package com.example.travel.controller;

import com.example.travel.entity.Booking;
import com.example.travel.entity.Hotel;
import com.example.travel.repository.BookingRepository;
import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;
import org.springframework.http.HttpStatus;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import java.time.LocalDate;
import java.time.ZoneId;
import java.time.temporal.ChronoUnit;

@RestController
@RequestMapping("/api/bookings")
public class BookingController {
    public record Request(String requestId, long hotelId, LocalDate checkIn,
                          LocalDate checkOut, int guests, long total) {}

    private final BookingRepository bookings;
    private final EntityManager db;

    public BookingController(BookingRepository bookings, EntityManager db) {
        this.bookings = bookings;
        this.db = db;
    }

    @PostMapping
    @Transactional
    @ResponseStatus(HttpStatus.CREATED)
    public Booking create(@RequestBody Request r) {
        if (r.requestId() == null || !r.requestId().matches("[a-zA-Z0-9-]{8,64}")
                || r.guests() < 1 || r.guests() > 8 || r.checkIn() == null || r.checkOut() == null
                || !r.checkOut().isAfter(r.checkIn())
                || ChronoUnit.DAYS.between(r.checkIn(), r.checkOut()) > 30) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST);
        }
        Hotel hotel = db.find(Hotel.class, r.hotelId(), LockModeType.PESSIMISTIC_WRITE);
        if (hotel == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        }
        var previous = bookings.findByRequestId(r.requestId());
        if (previous.isPresent()) {
            Booking b = previous.get();
            if (b.getHotel().getId() != r.hotelId() || b.getGuests() != r.guests()
                    || !b.getCheckIn().equals(r.checkIn()) || !b.getCheckOut().equals(r.checkOut())
                    || b.getTotal() != r.total()) {
                throw new ResponseStatusException(HttpStatus.CONFLICT);
            }
            return b;
        }
        if (r.checkIn().isBefore(LocalDate.now(ZoneId.of("Asia/Ho_Chi_Minh")))) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST);
        }
        Booking booking = new Booking(r.requestId(), hotel, r.checkIn(), r.checkOut(), r.guests());
        if (booking.getTotal() != r.total()) {
            throw new ResponseStatusException(HttpStatus.CONFLICT);
        }
        return bookings.save(booking);
    }
}
