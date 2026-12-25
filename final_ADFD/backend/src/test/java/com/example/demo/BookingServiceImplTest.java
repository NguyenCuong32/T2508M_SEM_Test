package com.example.demo;

import com.example.demo.dto.BookingResponse;
import com.example.demo.dto.CreateBookingRequest;
import com.example.demo.exception.BadRequestException;
import com.example.demo.exception.ResourceNotFoundException;
import com.example.demo.mappers.DefaultBookingMapper;
import com.example.demo.repositories.InMemoryBookingRepository;
import com.example.demo.repositories.InMemoryPlaceRepository;
import com.example.demo.services.BookingServiceImpl;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

public class BookingServiceImplTest {

    private BookingServiceImpl createService() {
        InMemoryBookingRepository bookingRepo = new InMemoryBookingRepository();
        return new BookingServiceImpl(
                bookingRepo,
                bookingRepo,
                new InMemoryPlaceRepository(),
                new DefaultBookingMapper()
        );
    }

    @Test
    public void testCreateListAndCancelBooking() {
        BookingServiceImpl service = createService();

        BookingResponse created = service.createBooking(
                new CreateBookingRequest("1", "Alice", "2027-01-10", 3)
        );
        assertNotNull(created.id());
        assertEquals("Hoi An", created.placeName());
        assertEquals(360.0, created.totalPrice());
        assertEquals("Alice", created.guestName());

        List<BookingResponse> all = service.getAllBookings();
        assertEquals(1, all.size());

        service.cancelBooking(created.id());
        assertTrue(service.getAllBookings().isEmpty());
    }

    @Test
    public void testValidationAndNotFoundExceptions() {
        BookingServiceImpl service = createService();

        assertThrows(
                BadRequestException.class,
                () -> service.createBooking(new CreateBookingRequest("1", "  ", "2027-01-10", 2))
        );
        assertThrows(
                BadRequestException.class,
                () -> service.createBooking(new CreateBookingRequest("1", "Alice", "2027-01-10", 0))
        );
        assertThrows(
                ResourceNotFoundException.class,
                () -> service.createBooking(new CreateBookingRequest("999", "Alice", "2027-01-10", 1))
        );
        assertThrows(
                ResourceNotFoundException.class,
                () -> service.cancelBooking("missing-id")
        );
    }
}
