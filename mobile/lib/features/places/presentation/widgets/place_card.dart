import 'package:material_ui/material_ui.dart';

import '../../data/place.dart';

class PlaceCard extends StatelessWidget {
  const PlaceCard({
    super.key,
    required this.place,
    required this.isSaved,
    required this.onSaved,
  });

  final Place place;
  final bool isSaved;
  final VoidCallback onSaved;

  Widget _image() {
    return Image.network(
      place.imageUri.toString(),
      fit: BoxFit.cover,
      width: double.infinity,
      semanticLabel: place.name,
      errorBuilder: (context, error, stackTrace) => const ColoredBox(
        color: Color(0xFFE9E4F1),
        child: Center(child: Icon(Icons.landscape_outlined, size: 38)),
      ),
    );
  }

  void _openDetails(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: SizedBox(
                  height: 190,
                  width: double.infinity,
                  child: _image(),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                place.name,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 4),
              Text(
                place.location,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              Text(place.description),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE9E5EF)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          InkWell(
            onTap: () => _openDetails(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SizedBox(width: double.infinity, child: _image()),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 9, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        place.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 15,
                            color: Color(0xFF665B77),
                          ),
                          const SizedBox(width: 3),
                          Expanded(
                            child: Text(
                              place.location,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: const Color(0xFF665B77),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 6,
            right: 6,
            child: IconButton(
              tooltip: isSaved ? 'Bỏ lưu ${place.name}' : 'Lưu ${place.name}',
              onPressed: onSaved,
              style: IconButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: isSaved
                    ? const Color(0xFFC04065)
                    : const Color(0xFF4D4260),
              ),
              iconSize: 19,
              icon: Icon(
                isSaved
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
