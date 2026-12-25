import 'package:flutter_test/flutter_test.dart';
import 'package:final_adfd/controllers/place_controller.dart';
import 'package:final_adfd/models/place.dart';
import 'package:final_adfd/models/place_sort_option.dart';
import 'package:final_adfd/repositories/place_repository.dart';

class _StubPlaceRepository implements IPlaceRepository {
  final List<Place> _data;
  final Object? _error;

  const _StubPlaceRepository({
    List<Place> data = const [],
    Object? error,
  })  : _data = data,
        _error = error;

  @override
  Future<List<Place>> getAllPlace() async {
    final error = _error;
    if (error != null) {
      throw error;
    }
    return _data;
  }
}

void main() {
  const samplePlaces = [
    Place(
      id: '1',
      name: 'Hoi An',
      imageUrl: '',
      rating: 4.0,
      category: 'Hotels',
      location: 'Quang Nam',
      price: 120.0,
    ),
    Place(
      id: '2',
      name: 'Sai Gon',
      imageUrl: '',
      rating: 4.5,
      category: 'Flights',
      location: 'Ho Chi Minh City',
      price: 150.0,
    ),
    Place(
      id: '3',
      name: 'Da Nang',
      imageUrl: '',
      rating: 4.8,
      category: 'Hotels',
      location: 'Central Coast',
      price: 95.0,
    ),
  ];

  test('Controller fetches places successfully', () async {
    final controller = PlaceController(const _StubPlaceRepository(data: samplePlaces));

    await controller.fetchPlaces();

    expect(controller.places.length, 3);
    expect(controller.filteredPlaces.length, 3);
    expect(controller.places.first.name, 'Hoi An');
    expect(controller.isLoading, false);
    expect(controller.errorMessage, isNull);
  });

  test('Controller captures error message on failure', () async {
    final controller = PlaceController(
      const _StubPlaceRepository(error: 'Network failure'),
    );

    await controller.fetchPlaces();

    expect(controller.places, isEmpty);
    expect(controller.isLoading, false);
    expect(controller.errorMessage, contains('Network failure'));
  });

  test('Controller filters, searches by location, sorts, and resets filters', () async {
    final controller = PlaceController(const _StubPlaceRepository(data: samplePlaces));
    await controller.fetchPlaces();

    controller.selectCategory('Hotels');
    expect(controller.filteredPlaces.map((p) => p.name), ['Hoi An', 'Da Nang']);

    controller.updateSearchQuery('central');
    expect(controller.filteredPlaces.map((p) => p.name), ['Da Nang']);

    controller.clearFilters();
    controller.selectSortOption(PlaceSortOption.ratingDesc);
    expect(controller.filteredPlaces.map((p) => p.name), ['Da Nang', 'Sai Gon', 'Hoi An']);

    controller.selectSortOption(PlaceSortOption.priceAsc);
    expect(controller.filteredPlaces.map((p) => p.name), ['Da Nang', 'Hoi An', 'Sai Gon']);

    controller.selectSortOption(PlaceSortOption.nameAsc);
    expect(controller.filteredPlaces.map((p) => p.name), ['Da Nang', 'Hoi An', 'Sai Gon']);
  });

  test('Controller toggles favorites and exposes favoritePlaces', () async {
    final controller = PlaceController(const _StubPlaceRepository(data: samplePlaces));
    await controller.fetchPlaces();

    expect(controller.isFavorite('1'), false);
    expect(controller.favoritePlaces, isEmpty);

    controller.toggleFavorite('1');
    expect(controller.isFavorite('1'), true);
    expect(controller.favoritePlaces.map((p) => p.name), ['Hoi An']);

    controller.toggleFavorite('1');
    expect(controller.isFavorite('1'), false);
    expect(controller.favoritePlaces, isEmpty);
  });

  test('FallbackPlaceRepository uses primary when available and fallback on error', () async {
    const primarySuccess = FallbackPlaceRepository(
      primary: _StubPlaceRepository(data: [
        Place(id: '10', name: 'Primary Place', imageUrl: '', rating: 5.0),
      ]),
      fallback: _StubPlaceRepository(data: samplePlaces),
    );
    expect((await primarySuccess.getAllPlace()).single.name, 'Primary Place');

    Object? capturedError;
    final primaryFails = FallbackPlaceRepository(
      primary: const _StubPlaceRepository(error: 'Server down'),
      fallback: const _StubPlaceRepository(data: samplePlaces),
      onFallback: (error) => capturedError = error,
    );
    final result = await primaryFails.getAllPlace();
    expect(result.length, 3);
    expect(capturedError, 'Server down');
  });
}
