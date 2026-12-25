import '../models/place.dart';
import '../models/place_sort_option.dart';
import 'i_place_filter_service.dart';

class DefaultPlaceFilterService implements IPlaceFilterService {
  const DefaultPlaceFilterService();

  @override
  List<Place> filter(
    List<Place> places, {
    required String category,
    required String searchQuery,
    PlaceSortOption sortOption = PlaceSortOption.featured,
  }) {
    final normalizedCategory = category.trim().toLowerCase();
    final normalizedQuery = searchQuery.trim().toLowerCase();

    final filtered = places.where((place) {
      final matchesCategory = normalizedCategory.isEmpty ||
          normalizedCategory == 'all' ||
          place.category.toLowerCase() == normalizedCategory;
      final matchesQuery = normalizedQuery.isEmpty ||
          place.name.toLowerCase().contains(normalizedQuery) ||
          place.location.toLowerCase().contains(normalizedQuery);
      return matchesCategory && matchesQuery;
    }).toList();

    switch (sortOption) {
      case PlaceSortOption.featured:
        break;
      case PlaceSortOption.ratingDesc:
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
      case PlaceSortOption.priceAsc:
        filtered.sort((a, b) => a.price.compareTo(b.price));
      case PlaceSortOption.nameAsc:
        filtered.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    }

    return filtered;
  }
}
