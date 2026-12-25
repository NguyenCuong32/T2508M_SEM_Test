package com.tasc.travel.controller;

import com.tasc.travel.model.Place;
import com.tasc.travel.repository.PlaceRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.context.WebApplicationContext;

import static org.hamcrest.Matchers.hasItem;
import static org.hamcrest.Matchers.hasSize;
import static org.hamcrest.Matchers.startsWith;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@Transactional
class BookingControllerTest {

    @Autowired
    private WebApplicationContext webApplicationContext;

    @Autowired
    private PlaceRepository placeRepository;

    private MockMvc mockMvc;

    @BeforeEach
    void setUp() {
        mockMvc = MockMvcBuilders.webAppContextSetup(webApplicationContext).build();
    }

    @Test
    void createAndRetrieveBookingDecrementsAvailableSeats() throws Exception {
        Place daNang = placeRepository.findAll().stream()
                .filter(p -> "Da Nang".equals(p.getName()))
                .findFirst()
                .orElseThrow();
        int initialSeats = daNang.getAvailableSeats();

        String payload = """
                {
                  "placeId": %d,
                  "passengerName": "Nguyen Van A",
                  "passengerEmail": "nguyenvana@example.com",
                  "passengerPhone": "0912345678",
                  "seatNumber": "1A",
                  "extraBaggage": true,
                  "paymentMethod": "Thẻ tín dụng / Ghi nợ"
                }
                """.formatted(daNang.getId());

        mockMvc.perform(post("/api/bookings")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(payload))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.bookingCode").value(startsWith("TASC-")))
                .andExpect(jsonPath("$.status").value("PAID"))
                .andExpect(jsonPath("$.totalPriceVnd").value(1700000))
                .andExpect(jsonPath("$.seatNumber").value("1A"))
                .andExpect(jsonPath("$.airline").value("Vietnam Airlines"));

        mockMvc.perform(get("/api/bookings"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(1)))
                .andExpect(jsonPath("$[*].passengerName").value(hasItem("Nguyen Van A")));

        Place updated = placeRepository.findById(daNang.getId()).orElseThrow();
        assertEquals(initialSeats - 1, updated.getAvailableSeats());
    }
}
