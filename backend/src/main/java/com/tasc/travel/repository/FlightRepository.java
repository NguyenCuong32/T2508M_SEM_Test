package com.tasc.travel.repository;

import com.tasc.travel.model.Flight;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for {@link Flight} entities.
 */
@Repository
public interface FlightRepository extends JpaRepository<Flight, Long> {
}
