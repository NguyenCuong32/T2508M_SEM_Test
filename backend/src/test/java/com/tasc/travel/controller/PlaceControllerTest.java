package com.tasc.travel.controller;

import static org.hamcrest.Matchers.greaterThanOrEqualTo;
import static org.hamcrest.Matchers.hasSize;
import static org.hamcrest.Matchers.is;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.web.servlet.MockMvc;

@SpringBootTest
@AutoConfigureMockMvc
class PlaceControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Test
    void getAllPlaceShouldReturnSeededPlaces() throws Exception {
        mockMvc.perform(get("/api/places/getAllPlace"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(greaterThanOrEqualTo(8))))
                .andExpect(jsonPath("$[0].name", is("Hoi An")))
                .andExpect(jsonPath("$[0].rating", is(4.0)))
                .andExpect(jsonPath("$[1].name", is("Sai Gon")))
                .andExpect(jsonPath("$[1].rating", is(4.5)));
    }

    @Test
    void getAllPlaceRootPathShouldAlsoReturnPlaces() throws Exception {
        mockMvc.perform(get("/getAllPlace"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(greaterThanOrEqualTo(8))));
    }

    @Test
    void filterAndSearchEndpointsShouldWork() throws Exception {
        mockMvc.perform(get("/api/places/category/Flights"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(greaterThanOrEqualTo(1))));

        mockMvc.perform(get("/api/places/search").param("keyword", "Hoi An"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[0].name", is("Hoi An")));
    }

    @Test
    void toggleFavoriteShouldUpdatePlaceState() throws Exception {
        mockMvc.perform(patch("/api/places/1/favorite"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.id", is(1)));
    }
}
