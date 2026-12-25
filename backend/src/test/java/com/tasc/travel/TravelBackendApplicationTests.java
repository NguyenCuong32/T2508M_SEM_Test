package com.tasc.travel;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.web.servlet.MockMvc;

import static org.hamcrest.Matchers.hasSize;
import static org.hamcrest.Matchers.is;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
class TravelBackendApplicationTests {

    @Autowired
    private MockMvc mockMvc;

    @Test
    void getAllPlaceReturnsSeededDestinations() throws Exception {
        mockMvc.perform(get("/api/places/getAllPlace"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(6)))
                .andExpect(jsonPath("$[0].name", is("Hoi An")))
                .andExpect(jsonPath("$[0].rating", is(4.0)))
                .andExpect(jsonPath("$[0].isFavorite", is(true)))
                .andExpect(jsonPath("$[1].name", is("Sai Gon")))
                .andExpect(jsonPath("$[1].rating", is(4.5)));
    }

    @Test
    void getAllHotelReturnsSeededHotels() throws Exception {
        mockMvc.perform(get("/api/hotels/getAllHotel"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(5)))
                .andExpect(jsonPath("$[0].name", is("Anantara Hoi An Resort")))
                .andExpect(jsonPath("$[0].location", is("Hoi An")));
    }

    @Test
    void getAllFlightReturnsSeededFlights() throws Exception {
        mockMvc.perform(get("/api/flights/getAllFlight"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(5)))
                .andExpect(jsonPath("$[0].airline", is("Vietnam Airlines")))
                .andExpect(jsonPath("$[0].flightCode", is("VN 213")));
    }
}
