import 'package:flutter/material.dart';

import '../models/place_model.dart';
import '../widgets/destination_card.dart';

/// Dedicated Search & Filter page (Bottom Navigation Tab 1).
class SearchPage extends StatefulWidget {
  const SearchPage({
    super.key,
    required this.places,
    required this.onToggleFavorite,
    required this.onOpenDetail,
  });

  final List<Place> places;
  final ValueChanged<Place> onToggleFavorite;
  final ValueChanged<Place> onOpenDetail;

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _queryController = TextEditingController();
  String _selectedFilter = 'All';
  String _sortBy = 'Rating';

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  List<Place> get _results {
    final query = _queryController.text.trim().toLowerCase();
    final filtered = widget.places.where((place) {
      final matchesQuery =
          query.isEmpty || place.name.toLowerCase().contains(query);
      if (!matchesQuery) {
        return false;
      }
      if (_selectedFilter == '4.5+ Stars') {
        return place.rating >= 4.5;
      }
      if (_selectedFilter == 'Favorites') {
        return place.isFavorite;
      }
      return true;
    }).toList();

    if (_sortBy == 'Rating') {
      filtered.sort((a, b) => b.rating.compareTo(a.rating));
    } else {
      filtered.sort((a, b) => a.name.compareTo(b.name));
    }
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Explore & Search',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                PopupMenuButton<String>(
                  initialValue: _sortBy,
                  onSelected: (value) {
                    setState(() {
                      _sortBy = value;
                    });
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 'Rating', child: Text('Top Rated')),
                    PopupMenuItem(value: 'Name', child: Text('Name (A - Z)')),
                  ],
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDE9FE),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.sort_rounded,
                          size: 18,
                          color: Color(0xFF6357CC),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _sortBy,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF6357CC),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                controller: _queryController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search Hoi An, Da Nang, Phu Quoc...',
                  hintStyle: const TextStyle(
                    color: Color(0xFF7B7F87),
                    fontSize: 14,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF6357CC),
                  ),
                  suffixIcon: _queryController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          onPressed: () {
                            _queryController.clear();
                            setState(() {});
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: ['All', '4.5+ Stars', 'Favorites'].map((filter) {
                final selected = _selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: selected,
                    selectedColor: const Color(0xFF6357CC),
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : const Color(0xFF4B5563),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    onSelected: (_) {
                      setState(() {
                        _selectedFilter = filter;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              '${results.length} destination(s) found',
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF6B7280),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: results.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.travel_explore_rounded,
                          size: 52,
                          color: Color(0xFFD1D5DB),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'No matching destinations found',
                          style: TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 0.88,
                        ),
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final place = results[index];
                      return DestinationCard(
                        place: place,
                        onToggleFavorite: () => widget.onToggleFavorite(place),
                        onTap: () => widget.onOpenDetail(place),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
