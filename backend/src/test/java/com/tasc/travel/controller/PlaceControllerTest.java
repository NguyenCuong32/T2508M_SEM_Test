package com.tasc.travel.controller;

import static org.hamcrest.Matchers.hasSize;
import static org.hamcrest.Matchers.is;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;

@SpringBootTest
@AutoConfigureMockMvc
class PlaceControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Test
    void getAllPlaceReturnsSeededDestinations() throws Exception {
        mockMvc.perform(get("/api/places/getAllPlace"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(8)))
                .andExpect(jsonPath("$[0].name", is("Hoi An")))
                .andExpect(jsonPath("$[0].rating", is(4.0)))
                .andExpect(jsonPath("$[0].imageUrl", is("/images/hoi_an.png")))
                .andExpect(jsonPath("$[0].isFavorite", is(true)))
                .andExpect(jsonPath("$[1].name", is("Sai Gon")))
                .andExpect(jsonPath("$[1].rating", is(4.5)));
    }

    @Test
    void getPlaceByIdReturnsSingleDestination() throws Exception {
        mockMvc.perform(get("/api/places/1"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.name", is("Hoi An")));
    }

    @Test
    void getPlaceByIdReturnsNotFoundForMissingPlace() throws Exception {
        mockMvc.perform(get("/api/places/999"))
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.status", is(404)));
    }

    @Test
    void searchPlacesFiltersByKeyword() throws Exception {
        mockMvc.perform(get("/api/places/search").param("keyword", "Hoi"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$", hasSize(1)))
                .andExpect(jsonPath("$[0].name", is("Hoi An")));
    }

    @Test
    void staticDestinationImageIsServedOverHttp() throws Exception {
        mockMvc.perform(get("/images/hoi_an.png"))
                .andExpect(status().isOk())
                .andExpect(content().contentTypeCompatibleWith(MediaType.IMAGE_PNG));
    }
}
