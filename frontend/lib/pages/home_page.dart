import 'package:flutter/material.dart';

import '../controllers/home_controller.dart';
import '../models/place.dart';

/// Home screen displaying travel categories, search bar, and scrollable
/// Popular Destinations loaded dynamically from the backend API.
class HomePage extends StatefulWidget {
  final HomeController controller;

  const HomePage({super.key, required this.controller});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.controller.loadPlaces();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: const Color(0xFFFAFAFC),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeaderWithSearch(context),
              const SizedBox(height: 42),
              _buildCategoryRow(),
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 22, 20, 12),
                child: Text(
                  'Popular Destinations',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF222222),
                  ),
                ),
              ),
              Expanded(child: _buildDestinationsArea()),
            ],
          ),
          bottomNavigationBar: _buildBottomNavBar(),
        );
      },
    );
  }

  Widget _buildHeaderWithSearch(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(20, topPadding + 22, 20, 46),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6B3CE9), Color(0xFF8A5AF7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(36),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hi Guy!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Where are you going next?',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 13.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          left: 20,
          right: 20,
          bottom: -24,
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              onChanged: widget.controller.setSearchQuery,
              decoration: const InputDecoration(
                hintText: 'Search your destination',
                hintStyle: TextStyle(
                  color: Color(0xFF9E9E9E),
                  fontSize: 14,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: Color(0xFF555555),
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: _CategoryButton(
              label: 'Hotels',
              icon: Icons.apartment,
              backgroundColor: const Color(0xFFFDE6DC),
              iconColor: const Color(0xFFF29963),
              isSelected: widget.controller.selectedCategory == 'Hotels',
              onTap: () => widget.controller.selectCategory('Hotels'),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: _CategoryButton(
              label: 'Flights',
              icon: Icons.airplanemode_active,
              backgroundColor: const Color(0xFFFCE2E5),
              iconColor: const Color(0xFFF17A8A),
              isSelected: widget.controller.selectedCategory == 'Flights',
              onTap: () => widget.controller.selectCategory('Flights'),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: _CategoryButton(
              label: 'All',
              icon: Icons.travel_explore,
              backgroundColor: const Color(0xFFE0F4F1),
              iconColor: const Color(0xFF4FB3A9),
              isSelected: widget.controller.selectedCategory == 'All',
              onTap: () => widget.controller.selectCategory('All'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDestinationsArea() {
    if (widget.controller.isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF6B3CE9)),
      );
    }

    if (widget.controller.errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                size: 44,
                color: Color(0xFF9E9E9E),
              ),
              const SizedBox(height: 12),
              Text(
                widget.controller.errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFF666666)),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: widget.controller.loadPlaces,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6B3CE9),
                  foregroundColor: Colors.white,
                ),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final places = widget.controller.filteredPlaces;
    if (places.isEmpty) {
      return const Center(
        child: Text(
          'No destinations found',
          style: TextStyle(color: Color(0xFF757575), fontSize: 15),
        ),
      );
    }

    return RefreshIndicator(
      color: const Color(0xFF6B3CE9),
      onRefresh: widget.controller.loadPlaces,
      child: GridView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        itemCount: places.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.92,
        ),
        itemBuilder: (context, index) {
          final place = places[index];
          return _DestinationCard(
            place: place,
            onFavoriteTap: () => widget.controller.toggleFavorite(place.id),
          );
        },
      ),
    );
  }

  Widget _buildBottomNavBar() {
    final activeIndex = widget.controller.selectedNavIndex;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _NavBarItem(
              icon: Icons.home,
              label: 'HOME',
              isSelected: activeIndex == 0,
              onTap: () => widget.controller.setNavIndex(0),
            ),
            _NavBarItem(
              icon: Icons.search,
              label: 'SEARCH',
              isSelected: activeIndex == 1,
              onTap: () => widget.controller.setNavIndex(1),
            ),
            _NavBarItem(
              icon: Icons.work,
              label: 'TRIPS',
              isSelected: activeIndex == 2,
              onTap: () => widget.controller.setNavIndex(2),
            ),
            _NavBarItem(
              icon: Icons.person,
              label: 'PROFILE',
              isSelected: activeIndex == 3,
              onTap: () => widget.controller.setNavIndex(3),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryButton({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 74,
            width: double.infinity,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(14),
              border: isSelected
                  ? Border.all(color: iconColor, width: 1.5)
                  : null,
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: const Color(0xFF444444),
            ),
          ),
        ],
      ),
    );
  }
}

class _DestinationCard extends StatelessWidget {
  final Place place;
  final VoidCallback onFavoriteTap;

  const _DestinationCard({
    required this.place,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            place.imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF7B61FF), Color(0xFF4D96FF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(
                  child: Icon(
                    Icons.landscape_rounded,
                    color: Colors.white70,
                    size: 40,
                  ),
                ),
              );
            },
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.65),
                ],
                stops: const [0.45, 1.0],
              ),
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: onFavoriteTap,
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(
                  place.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: place.isFavorite
                      ? const Color(0xFFE53935)
                      : Colors.white,
                  size: 22,
                ),
              ),
            ),
          ),
          Positioned(
            left: 10,
            right: 10,
            bottom: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  place.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.star,
                        size: 14,
                        color: Color(0xFFF5B400),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        place.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF222222),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (isSelected) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFEFEAFF),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: const Color(0xFF6B3CE9), size: 20),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF6B3CE9),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return IconButton(
      onPressed: onTap,
      icon: Icon(icon, color: const Color(0xFFBDBDBD), size: 22),
    );
  }
}
