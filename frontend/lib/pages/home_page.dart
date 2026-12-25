import 'package:flutter/material.dart';

import '../models/place_model.dart';
import '../services/place_service.dart';
import '../widgets/category_item.dart';
import '../widgets/destination_card.dart';

/// Main screen of the TASC Travel Mobile App.
class HomePage extends StatefulWidget {
  const HomePage({super.key, this.placeService});

  final PlaceService? placeService;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final PlaceService _placeService;
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  List<Place> _allPlaces = [];
  List<Place> _filteredPlaces = [];
  bool _isLoading = true;
  String? _errorMessage;
  int _selectedNavIndex = 0;
  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    _placeService = widget.placeService ?? PlaceService();
    _searchController.addListener(_applySearchFilter);
    _fetchPlaces();
  }

  @override
  void dispose() {
    _searchController.removeListener(_applySearchFilter);
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  Future<void> _fetchPlaces() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final places = await _placeService.getAllPlaces();
      if (!mounted) {
        return;
      }
      setState(() {
        _allPlaces = places;
        _isLoading = false;
      });
      _applySearchFilter();
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoading = false;
        _errorMessage =
            'Unable to load destinations. Please check that the backend server is running.';
      });
    }
  }

  void _applySearchFilter() {
    final query = _searchController.text.trim().toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredPlaces = List<Place>.from(_allPlaces);
      } else {
        _filteredPlaces = _allPlaces
            .where((place) => place.name.toLowerCase().contains(query))
            .toList();
      }
    });
  }

  void _toggleFavorite(Place place) {
    setState(() {
      place.isFavorite = !place.isFavorite;
    });
  }

  void _onCategoryTap(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderWithSearchBar(context),
          const SizedBox(height: 18),
          _buildCategoriesRow(),
          const SizedBox(height: 22),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Popular Destinations',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: _buildDestinationsContent(),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildHeaderWithSearchBar(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    const double headerContentHeight = 165;
    const double searchBarHeight = 52;

    return SizedBox(
      height: topPadding + headerContentHeight + (searchBarHeight / 2),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Purple gradient header with large bottom-left border radius
          Container(
            height: topPadding + headerContentHeight,
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(20, topPadding + 22, 20, 40),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF8F67E8),
                  Color(0xFF6357CC),
                ],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(35),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Hi Guy!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Where are you going next?',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          // Overlapping white search bar
          Positioned(
            left: 20,
            right: 20,
            bottom: 0,
            child: Container(
              height: searchBarHeight,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                focusNode: _searchFocusNode,
                textInputAction: TextInputAction.search,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF1F2937),
                ),
                decoration: InputDecoration(
                  hintText: 'Search your destination',
                  hintStyle: const TextStyle(
                    color: Color(0xFF7B7F87),
                    fontSize: 14,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF2B2D33),
                    size: 22,
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.close,
                            size: 18,
                            color: Color(0xFF7B7F87),
                          ),
                          onPressed: () {
                            _searchController.clear();
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          CategoryItem(
            label: 'Hotels',
            icon: Icons.apartment_rounded,
            backgroundColor: const Color(0xFFFEECDF),
            iconColor: const Color(0xFFFE9C5E),
            isSelected: _selectedCategory == 'Hotels',
            onTap: () => _onCategoryTap('Hotels'),
          ),
          const SizedBox(width: 14),
          CategoryItem(
            label: 'Flights',
            icon: Icons.flight_rounded,
            backgroundColor: const Color(0xFFFCE4E8),
            iconColor: const Color(0xFFF77777),
            isSelected: _selectedCategory == 'Flights',
            onTap: () => _onCategoryTap('Flights'),
          ),
          const SizedBox(width: 14),
          CategoryItem(
            label: 'All',
            icon: Icons.explore_rounded,
            backgroundColor: const Color(0xFFDCF4F1),
            iconColor: const Color(0xFF3EC8BC),
            isSelected: _selectedCategory == 'All',
            onTap: () => _onCategoryTap('All'),
          ),
        ],
      ),
    );
  }

  Widget _buildDestinationsContent() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF6357CC),
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                size: 48,
                color: Color(0xFF9CA3AF),
              ),
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF4B5563),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _fetchPlaces,
                icon: const Icon(Icons.refresh, size: 18),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6357CC),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_filteredPlaces.isEmpty) {
      return Center(
        child: Text(
          'No destinations found for "${_searchController.text.trim()}"',
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF6B7280),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _fetchPlaces,
      color: const Color(0xFF6357CC),
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 0.88,
        ),
        itemCount: _filteredPlaces.length,
        itemBuilder: (context, index) {
          final place = _filteredPlaces[index];
          return DestinationCard(
            place: place,
            onToggleFavorite: () => _toggleFavorite(place),
          );
        },
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    const items = [
      (icon: Icons.home_rounded, label: 'HOME'),
      (icon: Icons.search_rounded, label: 'SEARCH'),
      (icon: Icons.business_center_rounded, label: 'TRIPS'),
      (icon: Icons.person_rounded, label: 'PROFILE'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isSelected = _selectedNavIndex == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedNavIndex = index;
                  });
                  if (index == 1) {
                    _searchFocusNode.requestFocus();
                  }
                },
                behavior: HitTestBehavior.opaque,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(
                    horizontal: isSelected ? 16 : 12,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFEDE9FE)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.icon,
                        size: 22,
                        color: isSelected
                            ? const Color(0xFF6357CC)
                            : const Color(0xFFC5C7D0),
                      ),
                      if (isSelected) ...[
                        const SizedBox(width: 8),
                        Text(
                          item.label,
                          style: const TextStyle(
                            color: Color(0xFF6357CC),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
