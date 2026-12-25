import 'place_model.dart';

/// Represents a user's booked trip for a destination.
class TripBooking {
  TripBooking({
    required this.id,
    required this.place,
    required this.checkInDate,
    required this.guests,
    required this.category,
  });

  final String id;
  final Place place;
  final DateTime checkInDate;
  final int guests;
  final String category;
}
