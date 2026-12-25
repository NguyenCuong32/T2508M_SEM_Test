import '../models/booking.dart';
import '../models/create_booking_request.dart';

/// Repository contract for managing trip bookings (ISP & DIP).
abstract interface class IBookingRepository {
  Future<List<Booking>> getBookings();

  Future<Booking> createBooking(CreateBookingRequest request);

  Future<void> cancelBooking(String bookingId);
}
