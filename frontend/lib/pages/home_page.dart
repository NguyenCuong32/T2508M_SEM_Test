import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../constants/app_colors.dart';
import '../constants/app_styles.dart';
import '../models/place.dart';
import '../services/place_service.dart';
import '../widgets/category_selector.dart';
import '../widgets/home_bottom_nav_bar.dart';
import '../widgets/home_header.dart';
import '../widgets/popular_destinations_section.dart';
import 'place_detail_page.dart';

class HomePage extends StatefulWidget {
  final PlaceService? placeService;

  const HomePage({super.key, this.placeService});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final PlaceService _placeService;
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  List<Place> _allPlaces = [];
  String _selectedCategory = 'All';
  String _searchQuery = '';
  int _currentNavIndex = 0;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _placeService = widget.placeService ?? PlaceService();
    _loadPlaces();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadPlaces() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final places = await _placeService.getAllPlace();
      if (!mounted) {
        return;
      }
      setState(() {
        _allPlaces = places;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoading = false;
        _errorMessage = 'Unable to load destinations from server.\n$e';
      });
    }
  }

  List<Place> get _filteredPlaces {
    return _allPlaces.where((place) {
      final matchesFavoriteTab = _currentNavIndex != 2 || place.isFavorite;
      final matchesCategory = _selectedCategory == 'All' ||
          place.category.toLowerCase() == _selectedCategory.toLowerCase();
      final query = _searchQuery.trim().toLowerCase();
      final matchesQuery = query.isEmpty ||
          place.name.toLowerCase().contains(query) ||
          place.location.toLowerCase().contains(query);
      return matchesFavoriteTab && matchesCategory && matchesQuery;
    }).toList();
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
    });
  }

  void _onClearSearch() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
    });
  }

  Future<void> _onToggleFavorite(Place targetPlace) async {
    final index = _allPlaces.indexWhere((p) => p.id == targetPlace.id);
    if (index == -1) {
      return;
    }

    final optimistic = targetPlace.copyWith(isFavorite: !targetPlace.isFavorite);
    setState(() {
      _allPlaces[index] = optimistic;
    });

    try {
      final updated = await _placeService.toggleFavorite(targetPlace.id);
      if (!mounted) {
        return;
      }
      setState(() {
        _allPlaces[index] = updated;
      });
    } catch (_) {
    }
  }

  void _onPlaceTap(Place place) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => PlaceDetailPage(
          place: place,
          onToggleFavorite: () => _onToggleFavorite(place),
        ),
      ),
    );
  }

  void _onBottomNavTap(int index) {
    if (index == 1) {
      setState(() {
        _currentNavIndex = 1;
      });
      _searchFocusNode.requestFocus();
      return;
    }

    if (index == 3) {
      setState(() {
        _currentNavIndex = 3;
      });
      _showProfileSheet();
      return;
    }

    setState(() {
      _currentNavIndex = index;
    });
  }

  void _showProfileSheet() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 30,
                backgroundColor: AppColors.primaryEnd,
                child: FaIcon(
                  FontAwesomeIcons.solidUser,
                  color: Colors.white,
                  size: 26,
                ),
              ),
              const SizedBox(height: 12),
              const Text('TASC Traveler', style: AppStyles.sectionTitle),
              const SizedBox(height: 6),
              Text(
                'Saved destinations: ${_allPlaces.where((p) => p.isFavorite).length}',
                style: const TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    ).whenComplete(() {
      if (mounted && _currentNavIndex == 3) {
        setState(() {
          _currentNavIndex = 0;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final visiblePlaces = _filteredPlaces;
    final sectionTitle = _currentNavIndex == 2
        ? 'Saved Destinations'
        : 'Popular Destinations';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HomeHeader(
            searchController: _searchController,
            searchFocusNode: _searchFocusNode,
            onSearchChanged: _onSearchChanged,
            onClearSearch: _onClearSearch,
          ),
          const SizedBox(height: 18),
          CategorySelector(
            selectedCategory: _selectedCategory,
            onCategorySelected: _onCategorySelected,
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(sectionTitle, style: AppStyles.sectionTitle),
                if (!_isLoading && _errorMessage == null)
                  Text(
                    '${visiblePlaces.length} places',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: PopularDestinationsSection(
              isLoading: _isLoading,
              errorMessage: _errorMessage,
              places: visiblePlaces,
              onRefresh: _loadPlaces,
              onPlaceTap: _onPlaceTap,
              onToggleFavorite: _onToggleFavorite,
            ),
          ),
        ],
      ),
      bottomNavigationBar: HomeBottomNavBar(
        currentIndex: _currentNavIndex,
        onTap: _onBottomNavTap,
      ),
    );
  }
}
