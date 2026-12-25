/// Domain model representing a paid flight booking returned by `/api/bookings`.
class Booking {
  const Booking({
    required this.id,
    required this.bookingCode,
    required this.placeId,
    required this.destinationName,
    required this.airline,
    required this.flightCode,
    required this.route,
    required this.departureTime,
    required this.arrivalTime,
    required this.flightDuration,
    required this.seatNumber,
    required this.seatClass,
    required this.baggageOption,
    required this.hasWifi,
    required this.hasMeal,
    required this.passengerName,
    required this.passengerEmail,
    required this.passengerPhone,
    required this.paymentMethod,
    required this.totalPriceVnd,
    required this.status,
    required this.createdAt,
  });

  final int id;
  final String bookingCode;
  final int placeId;
  final String destinationName;
  final String airline;
  final String flightCode;
  final String route;
  final String departureTime;
  final String arrivalTime;
  final String flightDuration;
  final String seatNumber;
  final String seatClass;
  final String baggageOption;
  final bool hasWifi;
  final bool hasMeal;
  final String passengerName;
  final String passengerEmail;
  final String passengerPhone;
  final String paymentMethod;
  final int totalPriceVnd;
  final String status;
  final String createdAt;

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: (json['id'] as num?)?.toInt() ?? 0,
      bookingCode: json['bookingCode'] as String? ?? '',
      placeId: (json['placeId'] as num?)?.toInt() ?? 0,
      destinationName: json['destinationName'] as String? ?? '',
      airline: json['airline'] as String? ?? '',
      flightCode: json['flightCode'] as String? ?? '',
      route: json['route'] as String? ?? '',
      departureTime: json['departureTime'] as String? ?? '',
      arrivalTime: json['arrivalTime'] as String? ?? '',
      flightDuration: json['flightDuration'] as String? ?? '',
      seatNumber: json['seatNumber'] as String? ?? '',
      seatClass: json['seatClass'] as String? ?? 'Economy',
      baggageOption: json['baggageOption'] as String? ?? '',
      hasWifi: json['hasWifi'] as bool? ?? false,
      hasMeal: json['hasMeal'] as bool? ?? false,
      passengerName: json['passengerName'] as String? ?? '',
      passengerEmail: json['passengerEmail'] as String? ?? '',
      passengerPhone: json['passengerPhone'] as String? ?? '',
      paymentMethod: json['paymentMethod'] as String? ?? '',
      totalPriceVnd: (json['totalPriceVnd'] as num?)?.toInt() ?? 0,
      status: json['status'] as String? ?? 'PAID',
      createdAt: json['createdAt'] as String? ?? '',
    );
  }
}
