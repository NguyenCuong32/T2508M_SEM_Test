/// Represents a scheduled flight returned by `GET /api/flights/getAllFlight`.
class Flight {
  const Flight({
    required this.id,
    required this.airline,
    required this.flightCode,
    required this.departureCity,
    required this.arrivalCity,
    required this.departureTime,
    required this.arrivalTime,
    required this.duration,
    required this.price,
  });

  final int id;
  final String airline;
  final String flightCode;
  final String departureCity;
  final String arrivalCity;
  final String departureTime;
  final String arrivalTime;
  final String duration;
  final double price;

  factory Flight.fromJson(Map<String, dynamic> json) {
    return Flight(
      id: (json['id'] as num?)?.toInt() ?? 0,
      airline: (json['airline'] as String?) ?? '',
      flightCode: (json['flightCode'] as String?) ?? '',
      departureCity: (json['departureCity'] as String?) ?? '',
      arrivalCity: (json['arrivalCity'] as String?) ?? '',
      departureTime: (json['departureTime'] as String?) ?? '',
      arrivalTime: (json['arrivalTime'] as String?) ?? '',
      duration: (json['duration'] as String?) ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
