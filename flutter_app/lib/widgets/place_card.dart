import 'package:material_ui/material_ui.dart';

import '../models/place.dart';

enum PlaceCardAction { edit, delete }

class PlaceCard extends StatelessWidget {
  const PlaceCard({
    required this.place,
    required this.onFavorite,
    required this.onAction,
    super.key,
  });

  final Place place;
  final ValueChanged<bool> onFavorite;
  final ValueChanged<PlaceCardAction> onAction;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(17),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              place.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: const Color(0xFFE9E5F5),
                child: const Icon(Icons.landscape_rounded,
                    color: Color(0xFF7758D8), size: 42),
              ),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xCC171728)],
                  stops: [0.42, 1],
                ),
              ),
            ),
            Positioned(
              top: 8,
              left: 8,
              child: _CircleButton(
                icon: Icons.more_horiz_rounded,
                onPressed: () => _showActions(context),
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: _CircleButton(
                icon: place.isFavorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                color: place.isFavorite
                    ? const Color(0xFFE95768)
                    : const Color(0xFFE95768),
                onPressed: () => onFavorite(!place.isFavorite),
              ),
            ),
            Positioned(
              left: 11,
              right: 11,
              bottom: 11,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(place.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: 3),
                  Text(place.country,
                      style:
                          const TextStyle(color: Colors.white70, fontSize: 11)),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded,
                          color: Color(0xFFFFC83D), size: 16),
                      const SizedBox(width: 3),
                      Text(place.rating.toStringAsFixed(1),
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  Future<void> _showActions(BuildContext context) async {
    final action = await showModalBottomSheet<PlaceCardAction>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Edit destination'),
              onTap: () => Navigator.pop(context, PlaceCardAction.edit),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: Colors.red),
              title: const Text('Delete destination'),
              onTap: () => Navigator.pop(context, PlaceCardAction.delete),
            ),
          ],
        ),
      ),
    );
    if (action != null) onAction(action);
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({
    required this.icon,
    required this.onPressed,
    this.color = const Color(0xFFE95768),
  });

  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.white.withValues(alpha: 0.95),
        shape: const CircleBorder(),
        child: IconButton(
          onPressed: onPressed,
          icon: Icon(icon, color: color, size: 18),
          constraints: const BoxConstraints.tightFor(width: 32, height: 32),
          padding: EdgeInsets.zero,
          visualDensity: VisualDensity.compact,
        ),
      );
}
