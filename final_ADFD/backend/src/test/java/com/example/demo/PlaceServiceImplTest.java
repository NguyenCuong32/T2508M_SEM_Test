package com.example.demo;

import com.example.demo.dto.PlaceResponse;
import com.example.demo.exception.ResourceNotFoundException;
import com.example.demo.mappers.DefaultPlaceMapper;
import com.example.demo.models.Place;
import com.example.demo.repositories.PlaceReadRepository;
import com.example.demo.services.PlaceServiceImpl;
import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

public class PlaceServiceImplTest {

    private final List<Place> samplePlaces = List.of(
            new Place("1", "Hoi An", "https://example.com/hoian.jpg", 4.0, "Hotels", "Quang Nam", "Ancient town", 120.0),
            new Place("2", "Sai Gon", "https://example.com/saigon.jpg", 4.5, "Flights", "Ho Chi Minh City", "Vibrant city", 150.0)
    );

    private PlaceReadRepository stubRepo(List<Place> places) {
        return new PlaceReadRepository() {
            @Override
            public List<Place> findAll() {
                return places;
            }

            @Override
            public Optional<Place> findById(String id) {
                return places.stream().filter(p -> p.getId().equals(id)).findFirst();
            }
        };
    }

    @Test
    public void testGetAllPlacesMapsEntitiesToResponses() {
        PlaceServiceImpl service = new PlaceServiceImpl(stubRepo(samplePlaces), new DefaultPlaceMapper());

        List<PlaceResponse> result = service.getAllPlaces();

        assertEquals(2, result.size());
        assertEquals("1", result.get(0).id());
        assertEquals("Hoi An", result.get(0).name());
        assertEquals("Quang Nam", result.get(0).location());
        assertEquals(120.0, result.get(0).price());
    }

    @Test
    public void testSearchPlacesFiltersByCategoryAndLocation() {
        PlaceServiceImpl service = new PlaceServiceImpl(stubRepo(samplePlaces), new DefaultPlaceMapper());

        assertEquals(1, service.searchPlaces("Flights", "ho chi minh").size());
        assertEquals(2, service.searchPlaces("All", "").size());
        assertTrue(service.searchPlaces("Hotels", "saigon").isEmpty());
    }

    @Test
    public void testGetPlaceByIdThrowsWhenMissing() {
        PlaceServiceImpl service = new PlaceServiceImpl(stubRepo(samplePlaces), new DefaultPlaceMapper());

        assertEquals("Hoi An", service.getPlaceById("1").name());
        assertThrows(ResourceNotFoundException.class, () -> service.getPlaceById("999"));
    }

    @Test
    public void testGetAllPlacesReturnsEmptyListWhenRepositoryEmpty() {
        PlaceServiceImpl service = new PlaceServiceImpl(stubRepo(List.of()), new DefaultPlaceMapper());

        assertTrue(service.getAllPlaces().isEmpty());
    }
}
