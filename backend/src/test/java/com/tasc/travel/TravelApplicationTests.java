package com.tasc.travel;

import static org.assertj.core.api.Assertions.assertThat;

import com.tasc.travel.dto.PlaceResponse;
import com.tasc.travel.repository.PlaceRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.server.LocalServerPort;
import org.springframework.web.client.RestClient;

@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
class TravelApplicationTests {
    @Test
    void returnsAllPlacesInDisplayOrder(@LocalServerPort int port,
            @Autowired PlaceRepository repository) {
        var response = RestClient.create().get()
                .uri("http://localhost:" + port + "/api/places/getAllPlace")
                .retrieve().toEntity(PlaceResponse[].class);

        assertThat(response.getStatusCode().value()).isEqualTo(200);
        assertThat(response.getBody()).hasSize((int) repository.count())
                .allSatisfy(place -> {
                    assertThat(place.highlight()).isNotBlank();
                    assertThat(place.stayArea()).isNotBlank();
                    assertThat(place.airport()).isNotBlank();
                    assertThat(place.rating()).isBetween(0.0, 5.0);
                    assertThat(place.imageUrl()).startsWith("assets/images/");
                })
                .extracting(PlaceResponse::name).startsWith("Hoi An", "Sai Gon");

        assertThat(response.getBody()).extracting(PlaceResponse::id).isSorted().doesNotHaveDuplicates();
    }
}
