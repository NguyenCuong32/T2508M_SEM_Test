import 'package:diacritic/diacritic.dart';
import 'package:material_ui/material_ui.dart';

import '../models/place.dart';
import 'category_item.dart';
import 'destination_card.dart';

class DestinationGrid extends StatelessWidget {
  const DestinationGrid({
    super.key,
    required this.places,
    required this.onRetry,
    required this.category,
    required this.query,
    required this.saved,
    required this.favorites,
    required this.ranked,
    required this.onToggle,
  });
  final Future<List<Place>> places;
  final VoidCallback onRetry;
  final Category category;
  final String query;
  final bool saved, ranked;
  final Set<String> favorites;
  final ValueChanged<int>? onToggle;

  String normalize(String text) =>
      removeDiacritics(text.toLowerCase().replaceAll('đ', 'd'))
          .replaceAll(' ', '');

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Place>>(
      future: places,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Could not load destinations.'),
                  TextButton(onPressed: onRetry, child: const Text('Retry')),
                ],
              ),
            ),
          );
        }
        final all = snapshot.requireData;
        if (all.isEmpty) {
          return const Center(child: Text('No destinations available.'));
        }
        final term = normalize(query);
        final results = all
            .where(
              (p) =>
                  (!saved || favorites.contains(p.id.toString())) &&
                  normalize(p.name).contains(term),
            )
            .toList();
        if (results.isEmpty) {
          return Center(
            child: Text(
              saved && favorites.isEmpty
                  ? 'Tap a heart to save a place.'
                  : 'No matching destinations.',
            ),
          );
        }
        if (ranked) results.sort((a, b) => b.rating.compareTo(a.rating));
        return GridView.builder(
          key: ValueKey((saved, term, ranked, category)),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent:
                ((MediaQuery.sizeOf(context).width - 52) /
                        2 /
                        (category == Category.all ? 0.94 : 0.81))
                    .clamp(145.0, 220.0),
          ),
          itemCount: results.length,
          itemBuilder: (context, index) {
            final place = results[index];
            return DestinationCard(
              place: place,
              category: category,
              liked: favorites.contains(place.id.toString()),
              onToggle: onToggle == null ? null : () => onToggle!(place.id),
            );
          },
        );
      },
    );
  }
}
