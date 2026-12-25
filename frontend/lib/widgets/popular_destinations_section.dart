import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../constants/app_colors.dart';
import '../models/place.dart';
import 'place_card.dart';

class PopularDestinationsSection extends StatelessWidget {
  final bool isLoading;
  final String? errorMessage;
  final List<Place> places;
  final Future<void> Function() onRefresh;
  final ValueChanged<Place> onPlaceTap;
  final ValueChanged<Place> onToggleFavorite;

  const PopularDestinationsSection({
    super.key,
    required this.isLoading,
    required this.errorMessage,
    required this.places,
    required this.onRefresh,
    required this.onPlaceTap,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primaryEnd),
      );
    }

    if (errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const FaIcon(
                FontAwesomeIcons.cloudBolt,
                size: 42,
                color: AppColors.textSecondary,
              ),
              const SizedBox(height: 12),
              Text(
                errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: onRefresh,
                icon: const FaIcon(FontAwesomeIcons.arrowsRotate, size: 14),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryEnd,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (places.isEmpty) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: const [
            SizedBox(height: 60),
            Center(
              child: FaIcon(
                FontAwesomeIcons.mapLocationDot,
                size: 42,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 12),
            Center(
              child: Text(
                'No destinations found',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: AppColors.primaryEnd,
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: places.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 0.85,
        ),
        itemBuilder: (context, index) {
          final place = places[index];
          return PlaceCard(
            place: place,
            onTap: () => onPlaceTap(place),
            onToggleFavorite: () => onToggleFavorite(place),
          );
        },
      ),
    );
  }
}
