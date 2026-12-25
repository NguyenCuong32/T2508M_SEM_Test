/// Domain model representing a travel destination or flight returned by `getAllPlace`.
class Place {
  const Place({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.category,
    required this.isFavorite,
    this.airline,
    this.flightCode,
    this.departureAirport,
    this.arrivalAirport,
    this.departureTime,
    this.arrivalTime,
    this.flightDuration,
    this.seatClass,
    this.availableSeats,
    this.baggageAllowance,
    this.hasWifi,
    this.hasMeal,
    this.priceVnd,
  });

  final int id;
  final String name;
  final String imageUrl;
  final double rating;
  final String category;
  final bool isFavorite;

  // Flight-specific metadata (nullable for non-flight destinations).
  final String? airline;
  final String? flightCode;
  final String? departureAirport;
  final String? arrivalAirport;
  final String? departureTime;
  final String? arrivalTime;
  final String? flightDuration;
  final String? seatClass;
  final int? availableSeats;
  final String? baggageAllowance;
  final bool? hasWifi;
  final bool? hasMeal;
  final int? priceVnd;

  bool get isFlight => category == 'Flights';

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      category: json['category'] as String? ?? 'All',
      isFavorite:
          json['favorite'] as bool? ?? json['isFavorite'] as bool? ?? false,
      airline: json['airline'] as String?,
      flightCode: json['flightCode'] as String?,
      departureAirport: json['departureAirport'] as String?,
      arrivalAirport: json['arrivalAirport'] as String?,
      departureTime: json['departureTime'] as String?,
      arrivalTime: json['arrivalTime'] as String?,
      flightDuration: json['flightDuration'] as String?,
      seatClass: json['seatClass'] as String?,
      availableSeats: (json['availableSeats'] as num?)?.toInt(),
      baggageAllowance: json['baggageAllowance'] as String?,
      hasWifi: json['hasWifi'] as bool?,
      hasMeal: json['hasMeal'] as bool?,
      priceVnd: (json['priceVnd'] as num?)?.toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'rating': rating,
      'category': category,
      'favorite': isFavorite,
      'airline': airline,
      'flightCode': flightCode,
      'departureAirport': departureAirport,
      'arrivalAirport': arrivalAirport,
      'departureTime': departureTime,
      'arrivalTime': arrivalTime,
      'flightDuration': flightDuration,
      'seatClass': seatClass,
      'availableSeats': availableSeats,
      'baggageAllowance': baggageAllowance,
      'hasWifi': hasWifi,
      'hasMeal': hasMeal,
      'priceVnd': priceVnd,
    };
  }

  Place copyWith({
    int? id,
    String? name,
    String? imageUrl,
    double? rating,
    String? category,
    bool? isFavorite,
    String? airline,
    String? flightCode,
    String? departureAirport,
    String? arrivalAirport,
    String? departureTime,
    String? arrivalTime,
    String? flightDuration,
    String? seatClass,
    int? availableSeats,
    String? baggageAllowance,
    bool? hasWifi,
    bool? hasMeal,
    int? priceVnd,
  }) {
    return Place(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
      airline: airline ?? this.airline,
      flightCode: flightCode ?? this.flightCode,
      departureAirport: departureAirport ?? this.departureAirport,
      arrivalAirport: arrivalAirport ?? this.arrivalAirport,
      departureTime: departureTime ?? this.departureTime,
      arrivalTime: arrivalTime ?? this.arrivalTime,
      flightDuration: flightDuration ?? this.flightDuration,
      seatClass: seatClass ?? this.seatClass,
      availableSeats: availableSeats ?? this.availableSeats,
      baggageAllowance: baggageAllowance ?? this.baggageAllowance,
      hasWifi: hasWifi ?? this.hasWifi,
      hasMeal: hasMeal ?? this.hasMeal,
      priceVnd: priceVnd ?? this.priceVnd,
    );
  }
}
