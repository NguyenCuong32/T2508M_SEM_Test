import 'package:material_ui/material_ui.dart';

import '../models/place.dart';
import '../widgets/destination_card.dart';
import '../widgets/state_message_view.dart';

class SavedPlacesPage extends StatelessWidget {
  const SavedPlacesPage({
    super.key,
    required this.favoritePlaces,
    required this.onPlaceTap,
    required this.onToggleFavorite,
    required this.onExploreTap,
  });

  final List<Place> favoritePlaces;
  final ValueChanged<Place> onPlaceTap;
  final ValueChanged<Place> onToggleFavorite;
  final VoidCallback onExploreTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Text(
              'Saved Destinations',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
          ),
          Expanded(
            child: favoritePlaces.isEmpty
                ? StateMessageView(
                    icon: Icons.favorite_border_rounded,
                    title: 'No saved destinations yet',
                    subtitle: 'Tap the heart icon on any destination to save it here.',
                    actionLabel: 'Explore Destinations',
                    onAction: onExploreTap,
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 0.78,
                        ),
                    itemCount: favoritePlaces.length,
                    itemBuilder: (context, index) {
                      final place = favoritePlaces[index];
                      return DestinationCard(
                        place: place,
                        onTap: () => onPlaceTap(place),
                        onToggleFavorite: () => onToggleFavorite(place),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
