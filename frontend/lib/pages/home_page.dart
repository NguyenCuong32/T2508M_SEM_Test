import 'package:material_ui/material_ui.dart';

import '../config/api_config.dart';
import '../models/place.dart';
import '../services/place_service.dart';
import '../widgets/category_item.dart';
import '../widgets/home_bottom_nav.dart';
import '../widgets/home_header.dart';
import '../widgets/popular_destinations_grid.dart';
import 'place_detail_page.dart';
import 'profile_page.dart';
import 'saved_places_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.placeService});

  final PlaceService? placeService;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final PlaceService _placeService;
  late final bool _ownsService;
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final ScrollController _gridScrollController = ScrollController();

  List<Place> _places = [];
  bool _isLoading = true;
  String? _errorMessage;
  PlaceCategory _selectedCategory = PlaceCategory.all;
  String _searchQuery = '';
  bool _sortByHighestRating = false;
  int _selectedNavIndex = 0;

  @override
  void initState() {
    super.initState();
    _ownsService = widget.placeService == null;
    _placeService = widget.placeService ?? PlaceService();
    _loadPlaces();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    _gridScrollController.dispose();
    if (_ownsService) {
      _placeService.dispose();
    }
    super.dispose();
  }

  void _scrollToTop() {
    if (_gridScrollController.hasClients) {
      _gridScrollController.jumpTo(0);
    }
  }

  Future<void> _loadPlaces() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final loadedPlaces = await _placeService.getAllPlace();
      if (!mounted) {
        return;
      }
      setState(() {
        _places = loadedPlaces;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _errorMessage = error.toString();
        _isLoading = false;
      });
    }
  }

  List<Place> get _filteredPlaces {
    final query = _searchQuery.trim().toLowerCase();
    final filtered = _places.where((place) {
      final matchesCategory =
          _selectedCategory == PlaceCategory.all ||
          place.category.toLowerCase() == _selectedCategory.label.toLowerCase();
      final matchesSearch =
          query.isEmpty ||
          place.name.toLowerCase().contains(query) ||
          place.location.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();

    if (_sortByHighestRating) {
      filtered.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return filtered;
  }

  List<Place> get _favoritePlaces {
    return _places.where((place) => place.isFavorite).toList();
  }

  void _toggleFavorite(Place target) {
    setState(() {
      _places = _places.map((place) {
        if (place.id == target.id) {
          return place.copyWith(isFavorite: !place.isFavorite);
        }
        return place;
      }).toList();
    });
  }

  void _openDetail(Place place) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => PlaceDetailPage(
          place: place,
          onToggleFavorite: () => _toggleFavorite(place),
        ),
      ),
    );
  }

  void _handleNavSelection(int index) {
    if (index == 1) {
      setState(() {
        _selectedNavIndex = 0;
      });
      _searchFocusNode.requestFocus();
      return;
    }

    _searchFocusNode.unfocus();
    setState(() {
      _selectedNavIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      resizeToAvoidBottomInset: false,
      bottomNavigationBar: HomeBottomNav(
        selectedIndex: _selectedNavIndex,
        onSelect: _handleNavSelection,
      ),
      body: IndexedStack(
        index: _selectedNavIndex == 2 ? 1 : (_selectedNavIndex == 3 ? 2 : 0),
        children: [
          _buildHomeContent(),
          SavedPlacesPage(
            favoritePlaces: _favoritePlaces,
            onPlaceTap: _openDetail,
            onToggleFavorite: _toggleFavorite,
            onExploreTap: () {
              setState(() {
                _selectedNavIndex = 0;
              });
            },
          ),
          ProfilePage(
            totalPlaces: _places.length,
            favoriteCount: _favoritePlaces.length,
            apiEndpoint: ApiConfig.getAllPlaceEndpoint,
            onRefreshData: () {
              setState(() {
                _selectedNavIndex = 0;
              });
              _loadPlaces();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeHeader(
          searchController: _searchController,
          searchFocusNode: _searchFocusNode,
          searchQuery: _searchQuery,
          onSearchChanged: (value) {
            setState(() {
              _searchQuery = value;
            });
          },
          onClearSearch: () {
            _searchController.clear();
            setState(() {
              _searchQuery = '';
            });
          },
        ),
        const SizedBox(height: 18),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Expanded(
                child: CategoryItem(
                  category: PlaceCategory.hotels,
                  isSelected: _selectedCategory == PlaceCategory.hotels,
                  onTap: () {
                    _searchFocusNode.unfocus();
                    _scrollToTop();
                    setState(() {
                      _selectedCategory = PlaceCategory.hotels;
                    });
                  },
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: CategoryItem(
                  category: PlaceCategory.flights,
                  isSelected: _selectedCategory == PlaceCategory.flights,
                  onTap: () {
                    _searchFocusNode.unfocus();
                    _scrollToTop();
                    setState(() {
                      _selectedCategory = PlaceCategory.flights;
                    });
                  },
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: CategoryItem(
                  category: PlaceCategory.all,
                  isSelected: _selectedCategory == PlaceCategory.all,
                  onTap: () {
                    _searchFocusNode.unfocus();
                    _scrollToTop();
                    setState(() {
                      _selectedCategory = PlaceCategory.all;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Popular Destinations',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ),
              IconButton(
                tooltip: _sortByHighestRating
                    ? 'Default order'
                    : 'Sort by rating',
                onPressed: () {
                  setState(() {
                    _sortByHighestRating = !_sortByHighestRating;
                  });
                },
                icon: Icon(
                  Icons.sort_rounded,
                  color: _sortByHighestRating
                      ? const Color(0xFF6357CC)
                      : const Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: PopularDestinationsGrid(
            scrollController: _gridScrollController,
            places: _filteredPlaces,
            isLoading: _isLoading,
            errorMessage: _errorMessage,
            onRefresh: _loadPlaces,
            onRetry: _loadPlaces,
            onPlaceTap: _openDetail,
            onToggleFavorite: _toggleFavorite,
          ),
        ),
      ],
    );
  }
}
