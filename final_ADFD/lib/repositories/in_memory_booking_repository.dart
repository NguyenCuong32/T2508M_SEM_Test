import '../models/booking.dart';
import '../models/create_booking_request.dart';
import '../models/place.dart';
import 'i_booking_repository.dart';
import 'mock_place_repository.dart';

/// In-memory booking repository used for tests and offline fallback.
class InMemoryBookingRepository implements IBookingRepository {
  final List<Booking> _bookings = [];
  final List<Place> _catalog;
  int _nextId = 1;

  InMemoryBookingRepository({List<Place>? catalog})
      : _catalog = catalog ?? MockPlaceRepository.samplePlaces;

  @override
  Future<List<Booking>> getBookings() async {
    return List<Booking>.unmodifiable(_bookings);
  }

  @override
  Future<Booking> createBooking(CreateBookingRequest request) async {
    final place = _catalog.firstWhere(
      (item) => item.id == request.placeId,
      orElse: () => Place(
        id: request.placeId,
        name: 'Destination #${request.placeId}',
        imageUrl: '',
        rating: 4.5,
      ),
    );
    final booking = Booking(
      id: 'local-${_nextId++}',
      placeId: place.id,
      placeName: place.name,
      placeImageUrl: place.imageUrl,
      guestName: request.guestName.trim(),
      checkInDate: request.checkInDate.trim(),
      guests: request.guests,
      totalPrice: place.price * request.guests,
      createdAt: DateTime.now().toIso8601String(),
    );
    _bookings.add(booking);
    return booking;
  }

  @override
  Future<void> cancelBooking(String bookingId) async {
    _bookings.removeWhere((item) => item.id == bookingId);
  }
}
