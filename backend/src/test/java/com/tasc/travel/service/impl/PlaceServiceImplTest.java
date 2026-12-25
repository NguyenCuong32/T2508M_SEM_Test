package com.tasc.travel.service.impl;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import com.tasc.travel.model.Place;
import com.tasc.travel.repository.PlaceRepository;
import java.util.List;
import org.junit.jupiter.api.Test;

class PlaceServiceImplTest {

    @Test
    void getAllPlaceDelegatesToRepository() {
        PlaceRepository placeRepository = mock(PlaceRepository.class);
        when(placeRepository.findAll()).thenReturn(List.of(
            new Place(1L, "Hoi An", "https://example.com/hoian.jpg", 4.0, "Hotels", true),
            new Place(2L, "Sai Gon", "https://example.com/saigon.jpg", 4.5, "Flights", true)
        ));

        PlaceServiceImpl placeService = new PlaceServiceImpl(placeRepository);
        List<Place> places = placeService.getAllPlace();

        assertFalse(places.isEmpty());
        assertEquals(2, places.size());
        assertEquals("Hoi An", places.get(0).getName());
        assertEquals(4.0, places.get(0).getRating());
        assertEquals("Sai Gon", places.get(1).getName());
        assertEquals(4.5, places.get(1).getRating());
        verify(placeRepository).findAll();
    }
}
