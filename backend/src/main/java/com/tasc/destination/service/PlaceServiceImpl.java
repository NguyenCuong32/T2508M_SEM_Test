package com.tasc.destination.service;

import com.tasc.destination.entity.Place;
import com.tasc.destination.repository.PlaceRepository;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;

@Service
@Transactional
public class PlaceServiceImpl implements PlaceService {
    private final PlaceRepository placeRepository;

    public PlaceServiceImpl(PlaceRepository placeRepository) {
        this.placeRepository = placeRepository;
    }

    @Override
    @Transactional(readOnly = true)
    public List<Place> getAllPlace() {
        return placeRepository.findAll();
    }

    @Override
    @Transactional(readOnly = true)
    public Place getPlace(Long id) {
        return findPlace(id);
    }

    @Override
    public Place createPlace(Place place) {
        validate(place);
        place.setFavorite(false);
        return placeRepository.save(place);
    }

    @Override
    public Place updatePlace(Long id, Place place) {
        validate(place);
        Place current = findPlace(id);
        current.setName(place.getName().trim());
        current.setCountry(place.getCountry().trim());
        current.setRating(place.getRating());
        current.setImageUrl(place.getImageUrl().trim());
        return placeRepository.save(current);
    }

    @Override
    public Place updateFavorite(Long id, boolean favorite) {
        Place place = findPlace(id);
        place.setFavorite(favorite);
        return placeRepository.save(place);
    }

    @Override
    public void deletePlace(Long id) {
        placeRepository.delete(findPlace(id));
    }

    private Place findPlace(Long id) {
        return placeRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Place not found"));
    }

    private void validate(Place place) {
        if (place.getName() == null || place.getName().isBlank()
                || place.getCountry() == null || place.getCountry().isBlank()
                || place.getImageUrl() == null || place.getImageUrl().isBlank()
                || place.getRating() == null
                || place.getRating().doubleValue() < 0.0
                || place.getRating().doubleValue() > 5.0) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Place fields are invalid");
        }
    }
}
