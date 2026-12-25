import 'place_model.dart';

/// Represents a user's booked trip (destination, hotel, or flight).
class TripBooking {
  TripBooking({
    required this.id,
    required this.place,
    required this.checkInDate,
    required this.guests,
    required this.category,
    this.bookingCode,
    this.details,
    this.totalPrice,
  });

  final String id;
  final Place place;
  final DateTime checkInDate;
  final int guests;
  final String category;
  final String? bookingCode;
  final String? details;
  final double? totalPrice;
}
