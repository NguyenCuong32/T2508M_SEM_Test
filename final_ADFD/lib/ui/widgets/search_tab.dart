import 'package:flutter/material.dart';
import '../../controllers/place_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../models/place.dart';
import '../../models/place_sort_option.dart';
import 'popular_destinations_grid.dart';

/// Dedicated Search & Filter tab with category chips, sorting, and scrollable results.
class SearchTab extends StatefulWidget {
  final PlaceController controller;
  final ValueChanged<Place> onPlaceTapped;

  const SearchTab({
    super.key,
    required this.controller,
    required this.onPlaceTapped,
  });

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  late final TextEditingController _searchController;

  static const _categories = ['All', 'Hotels', 'Flights'];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.controller.searchQuery);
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
        if (_searchController.text != widget.controller.searchQuery) {
          _searchController.value = TextEditingValue(
            text: widget.controller.searchQuery,
            selection: TextSelection.collapsed(
              offset: widget.controller.searchQuery.length,
            ),
          );
        }

        final results = widget.controller.filteredPlaces;

        return SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Explore & Search',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _searchController,
                      onChanged: widget.controller.updateSearchQuery,
                      decoration: InputDecoration(
                        hintText: 'Search by name or location',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: widget.controller.searchQuery.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.close, size: 18),
                                onPressed: () => widget.controller.updateSearchQuery(''),
                              )
                            : null,
                        filled: true,
                        fillColor: AppColors.surfaceWhite,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _categories.map((category) {
                          final selected = widget.controller.selectedCategory == category;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(category),
                              selected: selected,
                              selectedColor: AppColors.primaryPurpleLight,
                              onSelected: (_) => widget.controller.selectCategory(category),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: PlaceSortOption.values.map((option) {
                          final selected = widget.controller.sortOption == option;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: FilterChip(
                              label: Text(option.label),
                              selected: selected,
                              selectedColor: AppColors.primaryPurpleLight,
                              onSelected: (_) => widget.controller.selectSortOption(option),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${results.length} destinations found',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                        TextButton(
                          onPressed: widget.controller.clearFilters,
                          child: const Text('Reset Filters'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: PopularDestinationsGrid(
                  places: results,
                  isLoading: widget.controller.isLoading,
                  errorMessage: widget.controller.errorMessage,
                  isFavorite: widget.controller.isFavorite,
                  onPlaceTapped: widget.onPlaceTapped,
                  onFavoriteToggle: widget.controller.toggleFavorite,
                  onRefresh: widget.controller.fetchPlaces,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
