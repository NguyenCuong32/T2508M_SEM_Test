package com.example.demo;

import com.example.demo.controllers.PlaceController;
import com.example.demo.models.Place;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

import java.util.List;

public class PlaceControllerTest {

    @Test
    public void testGetAllPlaceReturnsData() {
        PlaceController controller = new PlaceController();
        List<Place> places = controller.getAllPlace();

        assertNotNull(places);
        assertEquals(4, places.size());
        assertEquals("Hoi An", places.get(0).getName());
        assertEquals("Sai Gon", places.get(1).getName());
    }
}