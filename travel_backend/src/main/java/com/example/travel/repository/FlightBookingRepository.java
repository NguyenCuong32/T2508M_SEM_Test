package com.example.travel.repository;

import com.example.travel.entity.FlightBooking;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface FlightBookingRepository extends JpaRepository<FlightBooking, Long> {
    Optional<FlightBooking> findByRequestId(String requestId);
}
