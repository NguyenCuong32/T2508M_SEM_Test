package com.tasc.travel.controller;

import com.tasc.travel.entity.Hotel;
import com.tasc.travel.service.HotelService;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/hotels")
public class HotelController {

    private final HotelService hotelService;

    public HotelController(HotelService hotelService) {
        this.hotelService = hotelService;
    }

    @GetMapping("/getAllHotel")
    public List<Hotel> getAllHotel() {
        return hotelService.getAllHotel();
    }
}
