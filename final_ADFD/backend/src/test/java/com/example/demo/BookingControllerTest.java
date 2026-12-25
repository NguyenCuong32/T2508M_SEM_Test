package com.example.demo;

import com.example.demo.controllers.BookingController;
import com.example.demo.dto.BookingResponse;
import com.example.demo.dto.CreateBookingRequest;
import com.example.demo.mappers.DefaultBookingMapper;
import com.example.demo.repositories.InMemoryBookingRepository;
import com.example.demo.repositories.InMemoryPlaceRepository;
import com.example.demo.services.BookingServiceImpl;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;

public class BookingControllerTest {

    @Test
    public void testCreateGetAndCancelBookingEndpoints() {
        InMemoryBookingRepository bookingRepo = new InMemoryBookingRepository();
        BookingServiceImpl service = new BookingServiceImpl(
                bookingRepo,
                bookingRepo,
                new InMemoryPlaceRepository(),
                new DefaultBookingMapper()
        );
        BookingController controller = new BookingController(service);

        ResponseEntity<BookingResponse> created = controller.createBooking(
                new CreateBookingRequest("2", "Bob", "2027-02-01", 2)
        );
        assertEquals(HttpStatus.CREATED, created.getStatusCode());
        assertNotNull(created.getBody());
        assertEquals("Sai Gon", created.getBody().placeName());
        assertEquals(300.0, created.getBody().totalPrice());

        ResponseEntity<List<BookingResponse>> list = controller.getAllBookings();
        assertEquals(HttpStatus.OK, list.getStatusCode());
        assertEquals(1, list.getBody().size());

        ResponseEntity<Void> deleted = controller.cancelBooking(created.getBody().id());
        assertEquals(HttpStatus.NO_CONTENT, deleted.getStatusCode());
        assertEquals(0, controller.getAllBookings().getBody().size());
    }
}
