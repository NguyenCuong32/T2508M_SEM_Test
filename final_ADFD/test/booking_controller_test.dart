import 'package:flutter_test/flutter_test.dart';
import 'package:final_adfd/controllers/booking_controller.dart';
import 'package:final_adfd/models/booking.dart';
import 'package:final_adfd/models/create_booking_request.dart';
import 'package:final_adfd/repositories/booking_repository.dart';

class _FailingBookingRepository implements IBookingRepository {
  @override
  Future<void> cancelBooking(String bookingId) async => throw Exception('Cancel failed');

  @override
  Future<Booking> createBooking(CreateBookingRequest request) async =>
      throw Exception('Create failed');

  @override
  Future<List<Booking>> getBookings() async => throw Exception('Fetch failed');
}

void main() {
  test('BookingController fetches, creates, and cancels bookings', () async {
    final controller = BookingController(InMemoryBookingRepository());

    await controller.fetchBookings();
    expect(controller.bookings, isEmpty);

    final created = await controller.createBooking(
      const CreateBookingRequest(
        placeId: '1',
        guestName: 'Minh',
        checkInDate: '2027-03-01',
        guests: 3,
      ),
    );
    expect(created, isNotNull);
    expect(created!.placeName, 'Hoi An');
    expect(created.totalPrice, 360.0);
    expect(controller.bookings.length, 1);

    final cancelled = await controller.cancelBooking(created.id);
    expect(cancelled, true);
    expect(controller.bookings, isEmpty);
  });

  test('BookingController records error messages when repository throws', () async {
    final controller = BookingController(_FailingBookingRepository());

    await controller.fetchBookings();
    expect(controller.errorMessage, contains('Fetch failed'));

    final created = await controller.createBooking(
      const CreateBookingRequest(
        placeId: '1',
        guestName: 'Minh',
        checkInDate: '2027-03-01',
        guests: 1,
      ),
    );
    expect(created, isNull);
    expect(controller.errorMessage, contains('Create failed'));

    final cancelled = await controller.cancelBooking('any');
    expect(cancelled, false);
    expect(controller.errorMessage, contains('Cancel failed'));
  });
}
