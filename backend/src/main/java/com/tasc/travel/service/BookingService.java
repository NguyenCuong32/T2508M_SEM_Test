package com.tasc.travel.service;

import com.tasc.travel.dto.CreateBookingRequest;
import com.tasc.travel.model.Booking;

import java.util.List;

public interface BookingService {

    Booking createBooking(CreateBookingRequest request);

    List<Booking> getAllBookings();
}
