package com.example.demo;

import com.example.demo.controllers.PlaceController;
import com.example.demo.dto.PlaceResponse;
import com.example.demo.mappers.DefaultPlaceMapper;
import com.example.demo.repositories.InMemoryPlaceRepository;
import com.example.demo.services.PlaceService;
import com.example.demo.services.PlaceServiceImpl;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;

public class PlaceControllerTest {

    @Test
    public void testGetAllPlaceWithStubServiceReturnsOk() {
        List<PlaceResponse> stubData = List.of(
                new PlaceResponse("99", "Test Place", "https://example.com/test.jpg", 5.0, "Hotels", "Vietnam", "Desc", 100.0)
        );
        PlaceService stubService = new PlaceService() {
            @Override
            public List<PlaceResponse> getAllPlaces() {
                return stubData;
            }

            @Override
            public List<PlaceResponse> searchPlaces(String category, String keyword) {
                return stubData;
            }

            @Override
            public PlaceResponse getPlaceById(String id) {
                return stubData.get(0);
            }
        };
        PlaceController controller = new PlaceController(stubService);

        ResponseEntity<List<PlaceResponse>> response = controller.getAllPlace();

        assertEquals(HttpStatus.OK, response.getStatusCode());
        assertNotNull(response.getBody());
        assertEquals(1, response.getBody().size());
        assertEquals("Test Place", response.getBody().get(0).name());
        assertEquals(100.0, response.getBody().get(0).price());
    }

    @Test
    public void testGetAllPlaceSearchAndByIdWithWiredDependencies() {
        PlaceService service = new PlaceServiceImpl(new InMemoryPlaceRepository(), new DefaultPlaceMapper());
        PlaceController controller = new PlaceController(service);

        ResponseEntity<List<PlaceResponse>> allResponse = controller.getAllPlace();
        assertEquals(HttpStatus.OK, allResponse.getStatusCode());
        assertNotNull(allResponse.getBody());
        assertEquals(6, allResponse.getBody().size());
        assertEquals("Hoi An", allResponse.getBody().get(0).name());
        assertEquals(4.0, allResponse.getBody().get(0).rating());
        assertEquals("Sai Gon", allResponse.getBody().get(1).name());

        ResponseEntity<List<PlaceResponse>> searchResponse = controller.searchPlaces("Hotels", "hoi");
        assertEquals(1, searchResponse.getBody().size());
        assertEquals("Hoi An", searchResponse.getBody().get(0).name());

        ResponseEntity<PlaceResponse> byIdResponse = controller.getPlaceById("2");
        assertEquals(HttpStatus.OK, byIdResponse.getStatusCode());
        assertEquals("Sai Gon", byIdResponse.getBody().name());
    }
}
