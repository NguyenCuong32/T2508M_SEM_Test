package com.tasc.destination.service;

import com.tasc.destination.entity.Place;
import java.util.List;

public interface PlaceService {
    List<Place> getAllPlace();

    Place getPlace(Long id);

    Place createPlace(Place place);

    Place updatePlace(Long id, Place place);

    Place updateFavorite(Long id, boolean favorite);

    void deletePlace(Long id);
}
