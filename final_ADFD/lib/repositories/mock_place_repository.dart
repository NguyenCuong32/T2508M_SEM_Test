import '../models/place.dart';
import 'i_place_repository.dart';

/// In-memory mock implementation supplying sample Vietnamese destinations.
class MockPlaceRepository implements IPlaceRepository {
  final Duration delay;

  const MockPlaceRepository({
    this.delay = const Duration(milliseconds: 300),
  });

  static const List<Place> samplePlaces = [
    Place(
      id: '1',
      name: 'Hoi An',
      imageUrl: 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=600',
      rating: 4.0,
      category: 'Hotels',
      location: 'Quang Nam, Vietnam',
      description:
          'UNESCO-listed Ancient Town glowing with lanterns, historic shophouses, and riverside cafes.',
      price: 120.0,
    ),
    Place(
      id: '2',
      name: 'Sai Gon',
      imageUrl: 'https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=600',
      rating: 4.5,
      category: 'Flights',
      location: 'Ho Chi Minh City, Vietnam',
      description:
          'Vibrant southern metropolis known for iconic landmarks, street food, and lively nightlife.',
      price: 150.0,
    ),
    Place(
      id: '3',
      name: 'Da Nang',
      imageUrl: 'https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=600&q=80',
      rating: 4.8,
      category: 'Hotels',
      location: 'Central Coast, Vietnam',
      description:
          'Coastal city famous for My Khe Beach, Marble Mountains, and scenic bridges.',
      price: 135.0,
    ),
    Place(
      id: '4',
      name: 'Ha Long',
      imageUrl: 'https://images.unsplash.com/photo-1528127269322-539801943592?w=600',
      rating: 4.9,
      category: 'Flights',
      location: 'Quang Ninh, Vietnam',
      description:
          'Emerald waters dotted with thousands of towering limestone islands and overnight cruises.',
      price: 210.0,
    ),
    Place(
      id: '5',
      name: 'Sapa',
      imageUrl: 'https://images.unsplash.com/photo-1504457047772-27faf1c00561?w=600',
      rating: 4.7,
      category: 'Hotels',
      location: 'Lao Cai, Vietnam',
      description:
          'Misty mountain retreat featuring terraced rice fields, trekking trails, and highland culture.',
      price: 95.0,
    ),
    Place(
      id: '6',
      name: 'Phu Quoc',
      imageUrl: 'https://images.unsplash.com/photo-1540202404-a2f29016b523?w=600',
      rating: 4.6,
      category: 'Flights',
      location: 'Kien Giang, Vietnam',
      description:
          'Tropical pearl island offering white-sand beaches, clear sunsets, and seafood markets.',
      price: 180.0,
    ),
  ];

  @override
  Future<List<Place>> getAllPlace() async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    return List<Place>.unmodifiable(samplePlaces);
  }
}
