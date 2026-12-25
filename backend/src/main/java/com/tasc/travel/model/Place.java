package com.tasc.travel.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "places")
public class Place {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 120)
    private String name;

    @Column(name = "image_url", nullable = false, length = 500)
    private String imageUrl;

    @Column(nullable = false)
    private Double rating;

    @Column(nullable = false, length = 50)
    private String category;

    @Column(nullable = false)
    private Boolean favorite;

    @Column(length = 120)
    private String airline;

    @Column(name = "flight_code", length = 30)
    private String flightCode;

    @Column(name = "departure_airport", length = 10)
    private String departureAirport;

    @Column(name = "arrival_airport", length = 10)
    private String arrivalAirport;

    @Column(name = "departure_time", length = 10)
    private String departureTime;

    @Column(name = "arrival_time", length = 10)
    private String arrivalTime;

    @Column(name = "flight_duration", length = 30)
    private String flightDuration;

    @Column(name = "seat_class", length = 40)
    private String seatClass;

    @Column(name = "available_seats")
    private Integer availableSeats;

    @Column(name = "baggage_allowance", length = 120)
    private String baggageAllowance;

    @Column(name = "has_wifi")
    private Boolean hasWifi;

    @Column(name = "has_meal")
    private Boolean hasMeal;

    @Column(name = "price_vnd")
    private Long priceVnd;

    public Place() {
    }

    public Place(String name, String imageUrl, Double rating, String category, Boolean favorite) {
        this.name = name;
        this.imageUrl = imageUrl;
        this.rating = rating;
        this.category = category;
        this.favorite = favorite;
    }

    public Place(
            String name,
            String imageUrl,
            Double rating,
            String category,
            Boolean favorite,
            String airline,
            String flightCode,
            String departureAirport,
            String arrivalAirport,
            String departureTime,
            String arrivalTime,
            String flightDuration,
            String seatClass,
            Integer availableSeats,
            String baggageAllowance,
            Boolean hasWifi,
            Boolean hasMeal,
            Long priceVnd
    ) {
        this(name, imageUrl, rating, category, favorite);
        this.airline = airline;
        this.flightCode = flightCode;
        this.departureAirport = departureAirport;
        this.arrivalAirport = arrivalAirport;
        this.departureTime = departureTime;
        this.arrivalTime = arrivalTime;
        this.flightDuration = flightDuration;
        this.seatClass = seatClass;
        this.availableSeats = availableSeats;
        this.baggageAllowance = baggageAllowance;
        this.hasWifi = hasWifi;
        this.hasMeal = hasMeal;
        this.priceVnd = priceVnd;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public Double getRating() {
        return rating;
    }

    public void setRating(Double rating) {
        this.rating = rating;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public Boolean getFavorite() {
        return favorite;
    }

    public void setFavorite(Boolean favorite) {
        this.favorite = favorite;
    }

    public String getAirline() {
        return airline;
    }

    public void setAirline(String airline) {
        this.airline = airline;
    }

    public String getFlightCode() {
        return flightCode;
    }

    public void setFlightCode(String flightCode) {
        this.flightCode = flightCode;
    }

    public String getDepartureAirport() {
        return departureAirport;
    }

    public void setDepartureAirport(String departureAirport) {
        this.departureAirport = departureAirport;
    }

    public String getArrivalAirport() {
        return arrivalAirport;
    }

    public void setArrivalAirport(String arrivalAirport) {
        this.arrivalAirport = arrivalAirport;
    }

    public String getDepartureTime() {
        return departureTime;
    }

    public void setDepartureTime(String departureTime) {
        this.departureTime = departureTime;
    }

    public String getArrivalTime() {
        return arrivalTime;
    }

    public void setArrivalTime(String arrivalTime) {
        this.arrivalTime = arrivalTime;
    }

    public String getFlightDuration() {
        return flightDuration;
    }

    public void setFlightDuration(String flightDuration) {
        this.flightDuration = flightDuration;
    }

    public String getSeatClass() {
        return seatClass;
    }

    public void setSeatClass(String seatClass) {
        this.seatClass = seatClass;
    }

    public Integer getAvailableSeats() {
        return availableSeats;
    }

    public void setAvailableSeats(Integer availableSeats) {
        this.availableSeats = availableSeats;
    }

    public String getBaggageAllowance() {
        return baggageAllowance;
    }

    public void setBaggageAllowance(String baggageAllowance) {
        this.baggageAllowance = baggageAllowance;
    }

    public Boolean getHasWifi() {
        return hasWifi;
    }

    public void setHasWifi(Boolean hasWifi) {
        this.hasWifi = hasWifi;
    }

    public Boolean getHasMeal() {
        return hasMeal;
    }

    public void setHasMeal(Boolean hasMeal) {
        this.hasMeal = hasMeal;
    }

    public Long getPriceVnd() {
        return priceVnd;
    }

    public void setPriceVnd(Long priceVnd) {
        this.priceVnd = priceVnd;
    }
}
