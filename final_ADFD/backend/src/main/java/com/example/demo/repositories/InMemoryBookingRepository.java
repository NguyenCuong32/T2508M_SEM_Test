package com.example.demo.repositories;

import com.example.demo.models.Booking;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.concurrent.CopyOnWriteArrayList;

@Repository
public class InMemoryBookingRepository implements BookingReadRepository, BookingWriteRepository {

    private final List<Booking> bookings = new CopyOnWriteArrayList<>();

    @Override
    public List<Booking> findAll() {
        return List.copyOf(bookings);
    }

    @Override
    public Optional<Booking> findById(String id) {
        if (id == null) {
            return Optional.empty();
        }
        return bookings.stream()
                .filter(booking -> booking.getId().equals(id))
                .findFirst();
    }

    @Override
    public Booking save(Booking booking) {
        bookings.add(booking);
        return booking;
    }

    @Override
    public boolean deleteById(String id) {
        if (id == null) {
            return false;
        }
        return bookings.removeIf(booking -> booking.getId().equals(id));
    }
}
