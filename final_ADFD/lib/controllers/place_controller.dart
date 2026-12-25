import 'package:flutter/foundation.dart';
import '../models/place.dart';
import '../models/place_sort_option.dart';
import '../repositories/i_place_repository.dart';
import '../services/i_place_filter_service.dart';
import '../services/place_filter_service.dart';

/// State manager coordinating place fetching, filtering, sorting, and favorites (SRP & DIP).
class PlaceController extends ChangeNotifier {
  final IPlaceRepository _repository;
  final IPlaceFilterService _filterService;

  PlaceController(
    this._repository, {
    IPlaceFilterService filterService = const DefaultPlaceFilterService(),
  }) : _filterService = filterService;

  List<Place> _places = const [];
  bool _isLoading = false;
  String? _errorMessage;
  String _selectedCategory = 'All';
  String _searchQuery = '';
  PlaceSortOption _sortOption = PlaceSortOption.featured;
  final Set<String> _favoriteIds = {};
  bool _isDisposed = false;

  List<Place> get places => List<Place>.unmodifiable(_places);

  List<Place> get filteredPlaces => List<Place>.unmodifiable(
        _filterService.filter(
          _places,
          category: _selectedCategory,
          searchQuery: _searchQuery,
          sortOption: _sortOption,
        ),
      );

  List<Place> get favoritePlaces => List<Place>.unmodifiable(
        _places.where((place) => _favoriteIds.contains(place.id)),
      );

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  PlaceSortOption get sortOption => _sortOption;

  bool isFavorite(String placeId) => _favoriteIds.contains(placeId);

  // Task 3: Call api getAllPlace load dynamic data
  Future<void> fetchPlaces() async {
    _isLoading = true;
    _errorMessage = null;
    _safeNotifyListeners();

    try {
      _places = await _repository.getAllPlace();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      _safeNotifyListeners();
    }
  }

  void selectCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    _safeNotifyListeners();
  }

  void updateSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    _safeNotifyListeners();
  }

  void selectSortOption(PlaceSortOption option) {
    if (_sortOption == option) return;
    _sortOption = option;
    _safeNotifyListeners();
  }

  void clearFilters() {
    _selectedCategory = 'All';
    _searchQuery = '';
    _sortOption = PlaceSortOption.featured;
    _safeNotifyListeners();
  }

  void toggleFavorite(String placeId) {
    if (!_favoriteIds.remove(placeId)) {
      _favoriteIds.add(placeId);
    }
    _safeNotifyListeners();
  }

  void _safeNotifyListeners() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
