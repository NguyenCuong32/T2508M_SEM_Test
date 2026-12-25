package com.tasc.travel.controller;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.web.servlet.MockMvc;

@SpringBootTest
@AutoConfigureMockMvc
class HotelFlightControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Test
    void getAllHotel_returnsFourHotelsOrderedById() throws Exception {
        mockMvc.perform(get("/api/hotels/getAllHotel"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(4))
                .andExpect(jsonPath("$[0].name").value("Lantern Riverside"))
                .andExpect(jsonPath("$[0].city").value("Hoi An"))
                .andExpect(jsonPath("$[0].stars").value(4))
                .andExpect(jsonPath("$[0].pricePerNight").value(1200000));
    }

    @Test
    void getAllFlight_returnsFourFlightsOrderedById() throws Exception {
        mockMvc.perform(get("/api/flights/getAllFlight"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(4))
                .andExpect(jsonPath("$[0].airline").value("TASC Air"))
                .andExpect(jsonPath("$[0].origin").value("Ha Noi"))
                .andExpect(jsonPath("$[0].destination").value("Da Nang"))
                .andExpect(jsonPath("$[0].departureTime").value("06:30"))
                .andExpect(jsonPath("$[0].price").value(950000));
    }
}
