package com.example.travel;

import com.example.travel.repository.PlaceRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
class TravelApplicationTests {
    @Autowired
    private MockMvc mvc;

    @Autowired
    private PlaceRepository places;

    @Test
    void returnsSeededPlacesInIdOrder() throws Exception {
        mvc.perform(get("/api/places/getAllPlace"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(8))
                .andExpect(jsonPath("$[0].flights.length()").value(2))
                .andExpect(jsonPath("$[0].hotels.length()").value(2))
                .andExpect(jsonPath("$[0].id").value(1))
                .andExpect(jsonPath("$[0].name").value("Hoi An"))
                .andExpect(jsonPath("$[0].image").value("hoian.jpg"))
                .andExpect(jsonPath("$[0].rating").value(4.0))
                .andExpect(jsonPath("$[0].favorite").value(true))
                .andExpect(jsonPath("$[7].name").value("Phu Quoc"));
    }

    @Test
    @Transactional
    void returnsEmptyListWhenNoPlacesExist() throws Exception {
        places.deleteAll(); places.flush();
        mvc.perform(get("/api/places/getAllPlace"))
                .andExpect(status().isOk())
                .andExpect(content().json("[]"));
    }
    @Test
    @Transactional
    void createsBookingOnceAndValidatesAmounts() throws Exception {
        var hotel = places.findAll(org.springframework.data.domain.Sort.by("id")).getFirst().getHotels().getFirst();
        String body = """
            {"requestId":"demo-test-007","hotelId":%d,"guests":3,"checkIn":"2099-01-01","checkOut":"2099-01-03","total":3800000}
            """.formatted(hotel.getId());
        for (int i = 0; i < 2; i++) {
            mvc.perform(post("/api/bookings").contentType("application/json").content(body))
                    .andExpect(status().isCreated()).andExpect(jsonPath("$.rooms").value(2))
                    .andExpect(jsonPath("$.total").value(3800000));
        }
        org.junit.jupiter.api.Assertions.assertEquals(1, bookings.count());
        mvc.perform(post("/api/bookings").contentType("application/json")
                        .content(body.replace("007","008").replace("3800000","100")))
                .andExpect(status().isConflict());
        mvc.perform(post("/api/bookings").contentType("application/json")
                        .content(body.replace("2099-01-03","2099-01-01")))
                .andExpect(status().isBadRequest());
    }

    @Autowired
    private com.example.travel.repository.BookingRepository bookings;

    @Autowired
    private com.example.travel.repository.FlightBookingRepository tickets;

    @Test
    @Transactional
    void booksFlightOnceAndChecksDatePassengersAndFare() throws Exception {
        var all = places.findAll(org.springframework.data.domain.Sort.by("id"));
        for (var place : all) {
            org.junit.jupiter.api.Assertions.assertEquals(2, place.getFlights().size());
            org.junit.jupiter.api.Assertions.assertEquals(2, place.getHotels().size());
        }
        var flight = all.getFirst().getFlights().getFirst();
        var date = java.time.LocalDate.now().plusDays(3);
        String body = """
            {"requestId":"test-ticket-1","flightId":%d,"travelDate":"%s","passengers":2,"total":%d}
            """.formatted(flight.getId(), date, flight.getPrice() * 2);
        for (int i = 0; i < 2; i++) {
            mvc.perform(post("/api/flight-bookings").contentType("application/json").content(body))
                    .andExpect(status().isCreated()).andExpect(jsonPath("$.passengers").value(2))
                    .andExpect(jsonPath("$.total").value(flight.getPrice() * 2));
        }
        org.junit.jupiter.api.Assertions.assertEquals(1, tickets.count());
        String next = body.replace("ticket-1","ticket-2");
        mvc.perform(post("/api/flight-bookings").contentType("application/json")
                        .content(next.replace(date.toString(), "2001-01-01")))
                .andExpect(status().isBadRequest());
        mvc.perform(post("/api/flight-bookings").contentType("application/json")
                        .content(next.replace("\"passengers\":2","\"passengers\":0")))
                .andExpect(status().isBadRequest());
        mvc.perform(post("/api/flight-bookings").contentType("application/json")
                        .content(next.replace(Integer.toString(flight.getPrice() * 2),"10")))
                .andExpect(status().isConflict());
    }
}
