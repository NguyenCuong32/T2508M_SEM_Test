package com.tasc.travel.service.impl;

import com.tasc.travel.dto.CreateBookingRequest;
import com.tasc.travel.model.Booking;
import com.tasc.travel.model.Place;
import com.tasc.travel.repository.BookingRepository;
import com.tasc.travel.repository.PlaceRepository;
import com.tasc.travel.service.BookingService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.UUID;

@Service
public class BookingServiceImpl implements BookingService {

    private static final long EXTRA_BAGGAGE_FEE_VND = 250000L;
    private static final DateTimeFormatter CREATED_AT_FORMAT =
            DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    private final BookingRepository bookingRepository;
    private final PlaceRepository placeRepository;

    public BookingServiceImpl(BookingRepository bookingRepository, PlaceRepository placeRepository) {
        this.bookingRepository = bookingRepository;
        this.placeRepository = placeRepository;
    }

    @Override
    @Transactional
    public Booking createBooking(CreateBookingRequest request) {
        if (request == null || request.getPlaceId() == null) {
            throw new IllegalArgumentException("Thiếu thông tin chuyến bay (placeId).");
        }
        String passengerName = requireNonBlank(request.getPassengerName(), "Vui lòng nhập họ tên hành khách.");
        String passengerEmail = requireNonBlank(request.getPassengerEmail(), "Vui lòng nhập email.");
        String passengerPhone = requireNonBlank(request.getPassengerPhone(), "Vui lòng nhập số điện thoại.");
        String seatNumber = requireNonBlank(request.getSeatNumber(), "Vui lòng chọn ghế ngồi.");
        String paymentMethod = requireNonBlank(request.getPaymentMethod(), "Vui lòng chọn phương thức thanh toán.");

        Place place = placeRepository.findById(request.getPlaceId())
                .orElseThrow(() -> new IllegalArgumentException("Không tìm thấy chuyến bay với ID " + request.getPlaceId()));

        if (!"Flights".equalsIgnoreCase(place.getCategory())) {
            throw new IllegalArgumentException("Địa điểm này không phải chuyến bay.");
        }

        int seats = place.getAvailableSeats() == null ? 0 : place.getAvailableSeats();
        if (seats <= 0) {
            throw new IllegalArgumentException("Chuyến bay này đã hết ghế trống.");
        }

        place.setAvailableSeats(seats - 1);
        placeRepository.save(place);

        long basePrice = place.getPriceVnd() == null ? 0L : place.getPriceVnd();
        long totalPrice = basePrice + (request.isExtraBaggage() ? EXTRA_BAGGAGE_FEE_VND : 0L);

        String baggageBase = place.getBaggageAllowance() == null ? "" : place.getBaggageAllowance();
        String baggageOption = request.isExtraBaggage()
                ? baggageBase + " (+15kg thêm)"
                : baggageBase;

        Booking booking = new Booking();
        booking.setBookingCode("TASC-" + UUID.randomUUID().toString().substring(0, 6).toUpperCase());
        booking.setPlaceId(place.getId());
        booking.setDestinationName(place.getName());
        booking.setAirline(place.getAirline() == null ? "" : place.getAirline());
        booking.setFlightCode(place.getFlightCode() == null ? "" : place.getFlightCode());
        booking.setRoute(
                (place.getDepartureAirport() == null ? "" : place.getDepartureAirport())
                        + " → "
                        + (place.getArrivalAirport() == null ? "" : place.getArrivalAirport())
        );
        booking.setDepartureTime(place.getDepartureTime() == null ? "" : place.getDepartureTime());
        booking.setArrivalTime(place.getArrivalTime() == null ? "" : place.getArrivalTime());
        booking.setFlightDuration(place.getFlightDuration() == null ? "" : place.getFlightDuration());
        booking.setSeatNumber(seatNumber);
        booking.setSeatClass(place.getSeatClass() == null ? "Economy" : place.getSeatClass());
        booking.setBaggageOption(baggageOption);
        booking.setHasWifi(Boolean.TRUE.equals(place.getHasWifi()));
        booking.setHasMeal(Boolean.TRUE.equals(place.getHasMeal()));
        booking.setPassengerName(passengerName);
        booking.setPassengerEmail(passengerEmail);
        booking.setPassengerPhone(passengerPhone);
        booking.setPaymentMethod(paymentMethod);
        booking.setTotalPriceVnd(totalPrice);
        booking.setStatus("PAID");
        booking.setCreatedAt(LocalDateTime.now().format(CREATED_AT_FORMAT));

        return bookingRepository.save(booking);
    }

    @Override
    public List<Booking> getAllBookings() {
        return bookingRepository.findAllByOrderByIdDesc();
    }

    private String requireNonBlank(String value, String message) {
        if (value == null || value.trim().isEmpty()) {
            throw new IllegalArgumentException(message);
        }
        return value.trim();
    }
}
