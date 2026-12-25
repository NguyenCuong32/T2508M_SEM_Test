import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../models/place.dart';
import 'place_card.dart';

/// Scrollable 2-column grid for Popular Destinations with loading, error, empty states.
class PopularDestinationsGrid extends StatelessWidget {
  final List<Place> places;
  final bool isLoading;
  final String? errorMessage;
  final bool Function(String placeId) isFavorite;
  final ValueChanged<Place> onPlaceTapped;
  final ValueChanged<String> onFavoriteToggle;
  final Future<void> Function() onRefresh;

  const PopularDestinationsGrid({
    super.key,
    required this.places,
    required this.isLoading,
    required this.errorMessage,
    required this.isFavorite,
    required this.onPlaceTapped,
    required this.onFavoriteToggle,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading && places.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primaryPurple),
      );
    }

    if (errorMessage != null && places.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_outlined,
                size: 40,
                color: AppColors.textSecondary,
              ),
              const SizedBox(height: 12),
              Text(
                errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: onRefresh,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryPurple,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (places.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'No destinations found.',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 15),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: AppColors.primaryPurple,
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
        physics: const AlwaysScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.92,
        ),
        itemCount: places.length,
        itemBuilder: (context, index) {
          final place = places[index];
          return PlaceCard(
            place: place,
            isFavorite: isFavorite(place.id),
            onTap: () => onPlaceTapped(place),
            onFavoriteToggle: () => onFavoriteToggle(place.id),
          );
        },
      ),
    );
  }
}
