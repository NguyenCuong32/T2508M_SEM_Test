/// Immutable model representing a trip booking.
class Booking {
  final String id;
  final String placeId;
  final String placeName;
  final String placeImageUrl;
  final String guestName;
  final String checkInDate;
  final int guests;
  final double totalPrice;
  final String createdAt;

  const Booking({
    required this.id,
    required this.placeId,
    required this.placeName,
    required this.placeImageUrl,
    required this.guestName,
    required this.checkInDate,
    required this.guests,
    required this.totalPrice,
    required this.createdAt,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'].toString(),
      placeId: json['placeId'].toString(),
      placeName: json['placeName'] as String,
      placeImageUrl: (json['placeImageUrl'] as String?) ?? '',
      guestName: json['guestName'] as String,
      checkInDate: json['checkInDate'] as String,
      guests: (json['guests'] as num).toInt(),
      totalPrice: (json['totalPrice'] as num).toDouble(),
      createdAt: (json['createdAt'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'placeId': placeId,
      'placeName': placeName,
      'placeImageUrl': placeImageUrl,
      'guestName': guestName,
      'checkInDate': checkInDate,
      'guests': guests,
      'totalPrice': totalPrice,
      'createdAt': createdAt,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Booking &&
        other.id == id &&
        other.placeId == placeId &&
        other.placeName == placeName &&
        other.placeImageUrl == placeImageUrl &&
        other.guestName == guestName &&
        other.checkInDate == checkInDate &&
        other.guests == guests &&
        other.totalPrice == totalPrice &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(
        id,
        placeId,
        placeName,
        placeImageUrl,
        guestName,
        checkInDate,
        guests,
        totalPrice,
        createdAt,
      );
}
