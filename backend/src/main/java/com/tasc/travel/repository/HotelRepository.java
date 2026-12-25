package com.tasc.travel.repository;

import com.tasc.travel.model.Hotel;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for {@link Hotel} entities.
 */
@Repository
public interface HotelRepository extends JpaRepository<Hotel, Long> {
}
