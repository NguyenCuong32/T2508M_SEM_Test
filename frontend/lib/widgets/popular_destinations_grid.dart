import 'package:material_ui/material_ui.dart';

import '../models/place.dart';
import 'destination_card.dart';
import 'state_message_view.dart';

class PopularDestinationsGrid extends StatelessWidget {
  const PopularDestinationsGrid({
    super.key,
    required this.places,
    required this.isLoading,
    required this.errorMessage,
    required this.onRefresh,
    required this.onRetry,
    required this.onPlaceTap,
    required this.onToggleFavorite,
    this.scrollController,
  });

  final List<Place> places;
  final bool isLoading;
  final String? errorMessage;
  final Future<void> Function() onRefresh;
  final VoidCallback onRetry;
  final ValueChanged<Place> onPlaceTap;
  final ValueChanged<Place> onToggleFavorite;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF6357CC)),
      );
    }

    if (errorMessage != null) {
      return StateMessageView(
        icon: Icons.cloud_off_rounded,
        title: 'Unable to load destinations',
        subtitle: errorMessage!,
        actionLabel: 'Retry',
        onAction: onRetry,
      );
    }

    if (places.isEmpty) {
      return const StateMessageView(
        icon: Icons.travel_explore_rounded,
        title: 'No destinations found',
        subtitle: 'Try another search keyword or category.',
      );
    }

    return RefreshIndicator(
      color: const Color(0xFF6357CC),
      onRefresh: onRefresh,
      child: GridView.builder(
        controller: scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 0.78,
        ),
        itemCount: places.length,
        itemBuilder: (context, index) {
          final place = places[index];
          return DestinationCard(
            place: place,
            onTap: () => onPlaceTap(place),
            onToggleFavorite: () => onToggleFavorite(place),
          );
        },
      ),
    );
  }
}
