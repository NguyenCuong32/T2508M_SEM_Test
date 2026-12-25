/// Immutable request payload for creating a trip booking.
class CreateBookingRequest {
  final String placeId;
  final String guestName;
  final String checkInDate;
  final int guests;

  const CreateBookingRequest({
    required this.placeId,
    required this.guestName,
    required this.checkInDate,
    required this.guests,
  });

  Map<String, dynamic> toJson() {
    return {
      'placeId': placeId,
      'guestName': guestName,
      'checkInDate': checkInDate,
      'guests': guests,
    };
  }
}
