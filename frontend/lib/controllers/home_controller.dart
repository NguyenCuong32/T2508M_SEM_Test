import 'package:flutter/foundation.dart';

import '../models/place.dart';
import '../services/place_service.dart';

/// Controller managing state and business logic for [HomePage].
class HomeController extends ChangeNotifier {
  final PlaceService _placeService;

  List<Place> _places = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  String _selectedCategory = 'All';
  int _selectedNavIndex = 0;

  HomeController({required PlaceService placeService})
      : this._(placeService);

  HomeController._(this._placeService);

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  int get selectedNavIndex => _selectedNavIndex;

  /// Places filtered by active category and search query.
  List<Place> get filteredPlaces {
    final query = _searchQuery.trim().toLowerCase();
    return _places.where((place) {
      final matchesCategory =
          _selectedCategory == 'All' || place.category == _selectedCategory;
      final matchesQuery =
          query.isEmpty || place.name.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  /// Loads popular destinations from [PlaceService.getAllPlace].
  Future<void> loadPlaces() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _places = await _placeService.getAllPlace();
    } catch (error) {
      _errorMessage = 'Unable to load destinations. Please check the server.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSearchQuery(String value) {
    if (_searchQuery == value) {
      return;
    }
    _searchQuery = value;
    notifyListeners();
  }

  void selectCategory(String category) {
    if (_selectedCategory == category) {
      return;
    }
    _selectedCategory = category;
    notifyListeners();
  }

  void toggleFavorite(int placeId) {
    _places = _places
        .map(
          (place) => place.id == placeId
              ? place.copyWith(isFavorite: !place.isFavorite)
              : place,
        )
        .toList();
    notifyListeners();
  }

  void setNavIndex(int index) {
    if (_selectedNavIndex == index) {
      return;
    }
    _selectedNavIndex = index;
    notifyListeners();
  }

  @override
  void dispose() {
    _placeService.dispose();
    super.dispose();
  }
}
