package com.tasc.travel.service;

import com.tasc.travel.entity.Hotel;
import com.tasc.travel.repository.HotelRepository;
import java.util.List;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

@Service
public class HotelService {

    private final HotelRepository hotelRepository;

    public HotelService(HotelRepository hotelRepository) {
        this.hotelRepository = hotelRepository;
    }

    public List<Hotel> getAllHotel() {
        return hotelRepository.findAll(Sort.by("id"));
    }
}
