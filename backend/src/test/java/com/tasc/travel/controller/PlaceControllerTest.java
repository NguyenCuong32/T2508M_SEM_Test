package com.tasc.travel.controller;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.web.servlet.MockMvc;

@SpringBootTest
@AutoConfigureMockMvc
class PlaceControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Test
    void getAllPlaceDirectRouteReturnsPlacesJson() throws Exception {
        mockMvc.perform(get("/getAllPlace"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$[0].name").value("Hoi An"))
            .andExpect(jsonPath("$[0].rating").value(4.0))
            .andExpect(jsonPath("$[1].name").value("Sai Gon"))
            .andExpect(jsonPath("$[1].rating").value(4.5));
    }

    @Test
    void getAllPlaceApiRouteReturnsPlacesJson() throws Exception {
        mockMvc.perform(get("/api/places/getAllPlace"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.length()").value(6));
    }
}
