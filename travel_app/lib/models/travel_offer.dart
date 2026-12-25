sealed class TravelOffer {
  const TravelOffer(this.price);
  final int price;

  String get formattedPrice => formatPrice(price);
  static String formatPrice(int price) =>
      '${price.toString().replaceAllMapped(RegExp(r"(\d)(?=(\d{3})+$)"), (match) => "${match[1]}.")} ₫';
}

class Hotel extends TravelOffer {
  final int id;
  const Hotel(
    this.id,
    this.name,
    this.city,
    this.image,
    this.room,
    this.rating,
    super.price,
  );
  final String name, city, image, room;
  final double rating;
}

class Flight extends TravelOffer {
  const Flight(
    this.id,
    this.code,
    this.destination,
    this.from,
    this.to,
    this.departure,
    this.arrival,
    super.price,
  );
  final int id;
  final String code, destination, from, to, departure, arrival;
  bool get needsTransfer => destination != to;
  String get duration {
    int minutes(String time) =>
        int.parse(time.substring(0, 2)) * 60 + int.parse(time.substring(3));
    final elapsed = (minutes(arrival) - minutes(departure)) % 1440;
    return '${elapsed ~/ 60}h ${(elapsed % 60).toString().padLeft(2, "0")}m';
  }

  factory Flight.fromJson(Map<String, dynamic> json, String city) => Flight(
    json['id'],
    json['code'],
    city,
    json['origin'],
    json['arrivalCity'],
    json['departure'],
    json['arrival'],
    json['price'],
  );
}
