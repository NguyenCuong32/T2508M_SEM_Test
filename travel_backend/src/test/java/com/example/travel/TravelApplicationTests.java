package com.example.travel;

import com.example.travel.repository.PlaceRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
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
        places.deleteAllInBatch();
        mvc.perform(get("/api/places/getAllPlace"))
                .andExpect(status().isOk())
                .andExpect(content().json("[]"));
    }
}
