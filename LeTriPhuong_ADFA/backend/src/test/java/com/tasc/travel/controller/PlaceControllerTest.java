package com.tasc.travel.controller;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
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

    private static final String URL = "/api/places/getAllPlace";

    @Autowired
    private MockMvc mockMvc;

    @Test
    void getAllPlace_returnsSixPlacesOrderedById() throws Exception {
        mockMvc.perform(get(URL))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(6))
                .andExpect(jsonPath("$[0].id").value(1))
                .andExpect(jsonPath("$[0].name").value("Hoi An"))
                .andExpect(jsonPath("$[0].rating").value(4.0))
                .andExpect(jsonPath("$[0].imageUrl").value("/images/hoi-an.png"))
                .andExpect(jsonPath("$[1].name").value("Sai Gon"))
                .andExpect(jsonPath("$[1].rating").value(4.5));
    }

    @Test
    void getAllPlace_allowsCors() throws Exception {
        mockMvc.perform(get(URL).header("Origin", "http://localhost:5000"))
                .andExpect(status().isOk())
                .andExpect(header().string("Access-Control-Allow-Origin", "*"));
    }
}
