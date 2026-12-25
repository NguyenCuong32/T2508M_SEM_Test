package com.example.demo.models;

import java.util.Objects;

/**
 * Domain entity representing a customer trip booking.
 */
public class Booking {
    private String id;
    private String placeId;
    private String placeName;
    private String placeImageUrl;
    private String guestName;
    private String checkInDate;
    private int guests;
    private double totalPrice;
    private String createdAt;

    public Booking() {
    }

    public Booking(
            String id,
            String placeId,
            String placeName,
            String placeImageUrl,
            String guestName,
            String checkInDate,
            int guests,
            double totalPrice,
            String createdAt
    ) {
        this.id = id;
        this.placeId = placeId;
        this.placeName = placeName;
        this.placeImageUrl = placeImageUrl;
        this.guestName = guestName;
        this.checkInDate = checkInDate;
        this.guests = guests;
        this.totalPrice = totalPrice;
        this.createdAt = createdAt;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getPlaceId() {
        return placeId;
    }

    public void setPlaceId(String placeId) {
        this.placeId = placeId;
    }

    public String getPlaceName() {
        return placeName;
    }

    public void setPlaceName(String placeName) {
        this.placeName = placeName;
    }

    public String getPlaceImageUrl() {
        return placeImageUrl;
    }

    public void setPlaceImageUrl(String placeImageUrl) {
        this.placeImageUrl = placeImageUrl;
    }

    public String getGuestName() {
        return guestName;
    }

    public void setGuestName(String guestName) {
        this.guestName = guestName;
    }

    public String getCheckInDate() {
        return checkInDate;
    }

    public void setCheckInDate(String checkInDate) {
        this.checkInDate = checkInDate;
    }

    public int getGuests() {
        return guests;
    }

    public void setGuests(int guests) {
        this.guests = guests;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }

    public String getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(String createdAt) {
        this.createdAt = createdAt;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof Booking booking)) {
            return false;
        }
        return guests == booking.guests
                && Double.compare(booking.totalPrice, totalPrice) == 0
                && Objects.equals(id, booking.id)
                && Objects.equals(placeId, booking.placeId)
                && Objects.equals(placeName, booking.placeName)
                && Objects.equals(placeImageUrl, booking.placeImageUrl)
                && Objects.equals(guestName, booking.guestName)
                && Objects.equals(checkInDate, booking.checkInDate)
                && Objects.equals(createdAt, booking.createdAt);
    }

    @Override
    public int hashCode() {
        return Objects.hash(
                id, placeId, placeName, placeImageUrl, guestName, checkInDate, guests, totalPrice, createdAt
        );
    }
}
