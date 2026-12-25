import 'package:material_ui/material_ui.dart';

import '../models/place.dart';
import 'category_item.dart';

class DestinationCard extends StatelessWidget {
  const DestinationCard({
    super.key,
    required this.place,
    required this.category,
    required this.liked,
    required this.onToggle,
  });
  final Place place;
  final Category category;
  final bool liked;
  final VoidCallback? onToggle;

  void showDetails(BuildContext context) {
    FocusScope.of(context).unfocus();
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Image.asset(
                  place.imageUrl,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      place.name,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  const Icon(Icons.star_rounded, color: Colors.amber),
                  Text(place.rating.toStringAsFixed(1)),
                ],
              ),
              const SizedBox(height: 8),
              Text(place.highlight),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.hotel_rounded),
                title: const Text('Where to stay'),
                subtitle: Text(place.stayArea),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.flight_takeoff),
                title: const Text('Fly into'),
                subtitle: Text(place.airport),
              ),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onToggle == null
                      ? null
                      : () {
                          Navigator.pop(context);
                          onToggle!();
                        },
                  icon: Icon(liked ? Icons.favorite : Icons.favorite_border),
                  label: Text(liked ? 'Remove from saved' : 'Save destination'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tip = switch (category) {
      Category.hotels => place.stayArea,
      Category.flights => place.airport,
      Category.all => '',
    };
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: GestureDetector(
        onTap: () => showDetails(context),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(place.imageUrl, fit: BoxFit.cover),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xd9080824)],
                  stops: [0.28, 1],
                ),
              ),
            ),
            Positioned(
              left: 12,
              right: 10,
              bottom: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                    ),
                  ),
                  if (tip.isNotEmpty)
                    Text(
                      tip,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4,
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Colors.amber,
                        size: 19,
                      ),
                      Text(
                        place.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Positioned(
              right: 2,
              top: 2,
              child: IconButton(
                tooltip: liked ? 'Unsave ${place.name}' : 'Save ${place.name}',
                onPressed: onToggle,
                icon: CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.white,
                  child: Icon(
                    liked ? Icons.favorite : Icons.favorite_border,
                    color: const Color(0xffe33155),
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
