package com.tasc.travel.repository;

import com.tasc.travel.entity.Place;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PlaceRepository extends JpaRepository<Place, Long> {

    List<Place> findByCategoryIgnoreCase(String category);

    List<Place> findByNameContainingIgnoreCaseOrLocationContainingIgnoreCase(String name, String location);
}
