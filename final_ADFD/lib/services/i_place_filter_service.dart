import '../models/place.dart';
import '../models/place_sort_option.dart';

/// Abstraction for filtering and sorting destinations (ISP & DIP).
abstract interface class IPlaceFilterService {
  List<Place> filter(
    List<Place> places, {
    required String category,
    required String searchQuery,
    PlaceSortOption sortOption = PlaceSortOption.featured,
  });
}
