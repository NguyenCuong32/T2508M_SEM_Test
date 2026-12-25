package com.example.travel.controller;

import com.example.travel.entity.Flight;
import com.example.travel.entity.FlightBooking;
import com.example.travel.repository.FlightBookingRepository;
import jakarta.persistence.EntityManager;
import jakarta.persistence.LockModeType;
import org.springframework.http.HttpStatus;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import java.time.*;

@RestController
@RequestMapping("/api/flight-bookings")
public class FlightBookingController {
    public record Request(String requestId, long flightId, LocalDate travelDate, int passengers, long total) {}

    private final FlightBookingRepository bookings;
    private final EntityManager db;

    public FlightBookingController(FlightBookingRepository bookings, EntityManager db) {
        this.bookings = bookings;
        this.db = db;
    }

    @PostMapping
    @Transactional
    @ResponseStatus(HttpStatus.CREATED)
    public FlightBooking create(@RequestBody Request r) {
        if (r.requestId() == null || !r.requestId().matches("[a-zA-Z0-9-]{8,64}")
                || r.passengers() < 1 || r.passengers() > 9 || r.travelDate() == null) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST);
        }
        Flight flight = db.find(Flight.class, r.flightId(), LockModeType.PESSIMISTIC_WRITE);
        if (flight == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        }
        var previous = bookings.findByRequestId(r.requestId());
        if (previous.isPresent()) {
            var ticket = previous.get();
            if (ticket.getFlight().getId() != r.flightId() || !ticket.getTravelDate().equals(r.travelDate())
                    || ticket.getPassengers() != r.passengers() || ticket.getTotal() != r.total()) {
                throw new ResponseStatusException(HttpStatus.CONFLICT);
            }
            return ticket;
        }
        var now = LocalDateTime.now(ZoneId.of("Asia/Ho_Chi_Minh"));
        if (!r.travelDate().atTime(LocalTime.parse(flight.getDeparture())).isAfter(now)
                || r.travelDate().isAfter(now.toLocalDate().plusDays(365))) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST);
        }
        var ticket = new FlightBooking(r.requestId(), flight, r.travelDate(), r.passengers());
        if (ticket.getTotal() != r.total()) {
            throw new ResponseStatusException(HttpStatus.CONFLICT);
        }
        return bookings.save(ticket);
    }
}
