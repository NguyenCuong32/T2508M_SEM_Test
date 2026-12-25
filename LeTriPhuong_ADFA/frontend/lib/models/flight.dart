/// A flight returned by the `getAllFlight` API.
class Flight {
  const Flight({
    required this.airline,
    required this.origin,
    required this.destination,
    required this.departureTime,
    required this.price,
  });

  factory Flight.fromJson(Map<String, dynamic> json) {
    return Flight(
      airline: json['airline'] as String,
      origin: json['origin'] as String,
      destination: json['destination'] as String,
      departureTime: json['departureTime'] as String,
      price: json['price'] as int,
    );
  }

  final String airline;
  final String origin;
  final String destination;
  final String departureTime;
  final int price;
}
