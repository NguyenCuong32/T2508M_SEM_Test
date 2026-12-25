sealed class TravelOffer {
  const TravelOffer(this.price);
  final int price;

  String get formattedPrice =>
      '${price.toString().replaceAllMapped(RegExp(r"(\d)(?=(\d{3})+$)"), (match) => "${match[1]}.")} ₫';
}

class Hotel extends TravelOffer {
  const Hotel(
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
    this.from,
    this.to,
    this.departure,
    this.arrival,
    this.duration,
    super.price,
  );
  final String from, to, departure, arrival, duration;
}

const sampleHotels = [
  Hotel('Lantern House', 'Hoi An', 'hoian.jpg', 'Garden double', 4.8, 950000),
  Hotel(
    'Blue Bay Hotel',
    'Da Nang',
    'danang.jpg',
    'Sea view twin',
    4.6,
    1250000,
  ),
  Hotel(
    'Pine Hill Lodge',
    'Da Lat',
    'dalat.jpg',
    'Standard double',
    4.5,
    720000,
  ),
  Hotel(
    'Palm Cove Resort',
    'Phu Quoc',
    'phuquoc.jpg',
    'Beach bungalow',
    4.9,
    1850000,
  ),
];
const sampleFlights = [
  Flight('Ha Noi', 'Da Nang', '07:15', '08:35', '1h 20m', 1090000),
  Flight('Sai Gon', 'Phu Quoc', '09:30', '10:30', '1h 00m', 790000),
  Flight('Da Nang', 'Sai Gon', '13:10', '14:40', '1h 30m', 960000),
  Flight('Sai Gon', 'Ha Noi', '18:45', '20:55', '2h 10m', 1490000),
];
