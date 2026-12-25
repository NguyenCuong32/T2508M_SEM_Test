package com.tasc.travel.repository;

import com.tasc.travel.model.Place;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for {@link Place} entities.
 */
@Repository
public interface PlaceRepository extends JpaRepository<Place, Long> {
}
