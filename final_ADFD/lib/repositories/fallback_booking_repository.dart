import '../models/booking.dart';
import '../models/create_booking_request.dart';
import 'i_booking_repository.dart';

/// Decorator combining a primary API booking repository with a local fallback (OCP & DIP).
class FallbackBookingRepository implements IBookingRepository {
  final IBookingRepository _primary;
  final IBookingRepository _fallback;
  final void Function(Object error)? onFallback;

  const FallbackBookingRepository({
    required IBookingRepository primary,
    required IBookingRepository fallback,
    this.onFallback,
  })  : _primary = primary,
        _fallback = fallback;

  @override
  Future<List<Booking>> getBookings() async {
    try {
      return await _primary.getBookings();
    } catch (error) {
      onFallback?.call(error);
      return _fallback.getBookings();
    }
  }

  @override
  Future<Booking> createBooking(CreateBookingRequest request) async {
    try {
      return await _primary.createBooking(request);
    } catch (error) {
      onFallback?.call(error);
      return _fallback.createBooking(request);
    }
  }

  @override
  Future<void> cancelBooking(String bookingId) async {
    try {
      await _primary.cancelBooking(bookingId);
    } catch (error) {
      onFallback?.call(error);
      await _fallback.cancelBooking(bookingId);
    }
  }
}
