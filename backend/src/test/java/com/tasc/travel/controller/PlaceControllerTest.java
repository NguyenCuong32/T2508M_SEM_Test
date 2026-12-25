package com.tasc.travel.controller;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import static org.hamcrest.Matchers.hasSize;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
class PlaceControllerTest {

    @Autowired
    private WebApplicationContext webApplicationContext;

    private MockMvc mockMvc;

    @BeforeEach
    void setUp() {
        mockMvc = MockMvcBuilders.webAppContextSetup(webApplicationContext).build();
    }

    @Test
    void getAllPlaceEndpointReturnsSeededPlaces() throws Exception {
        mockMvc.perform(get("/api/places/getAllPlace"))
                .andExpect(status().isOk())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_JSON))
                .andExpect(jsonPath("$", hasSize(8)))
                .andExpect(jsonPath("$[0].name").value("Hoi An"))
                .andExpect(jsonPath("$[0].rating").value(4.0))
                .andExpect(jsonPath("$[1].name").value("Sai Gon"))
                .andExpect(jsonPath("$[1].rating").value(4.5))
                .andExpect(jsonPath("$[2].name").value("Da Nang"))
                .andExpect(jsonPath("$[2].airline").value("Vietnam Airlines"))
                .andExpect(jsonPath("$[2].flightCode").value("VN120"))
                .andExpect(jsonPath("$[2].hasWifi").value(true))
                .andExpect(jsonPath("$[2].hasMeal").value(true));
    }

    @Test
    void getAllPlaceAliasEndpointReturnsSeededPlaces() throws Exception {
        mockMvc.perform(get("/api/getAllPlace"))
                .andExpect(status().isOk())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_JSON))
                .andExpect(jsonPath("$", hasSize(8)))
                .andExpect(jsonPath("$[0].name").value("Hoi An"))
                .andExpect(jsonPath("$[1].name").value("Sai Gon"));
    }
}
