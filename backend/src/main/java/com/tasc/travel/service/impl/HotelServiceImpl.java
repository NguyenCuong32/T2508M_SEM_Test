package com.tasc.travel.service.impl;

import com.tasc.travel.model.Hotel;
import com.tasc.travel.repository.HotelRepository;
import com.tasc.travel.service.HotelService;
import java.util.List;
import org.springframework.stereotype.Service;

/**
 * Default implementation of {@link HotelService}.
 */
@Service
public class HotelServiceImpl implements HotelService {

    private final HotelRepository hotelRepository;

    public HotelServiceImpl(HotelRepository hotelRepository) {
        this.hotelRepository = hotelRepository;
    }

    @Override
    public List<Hotel> getAllHotels() {
        return hotelRepository.findAll();
    }
}
