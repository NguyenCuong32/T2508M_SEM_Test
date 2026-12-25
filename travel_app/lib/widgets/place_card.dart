import 'package:flutter/material.dart';

import '../models/place.dart';

class PlaceCard extends StatelessWidget {
  const PlaceCard({
    super.key,
    required this.place,
    required this.saved,
    required this.onSave,
  });
  final Place place;
  final bool saved;
  final VoidCallback onSave;
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(10),
    child: Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/images/${place.image}',
          fit: BoxFit.cover,
          errorBuilder: (_, error, stack) => const ColoredBox(
            color: Color(0xff887eaa),
            child: Icon(Icons.landscape, color: Colors.white),
          ),
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Color(0x66000000),
                Color(0x22000000),
              ],
              stops: [.36, .67, 1],
            ),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: IconButton(
            tooltip: saved ? 'Remove ${place.name}' : 'Save ${place.name}',
            onPressed: onSave,
            icon: Icon(
              saved ? Icons.favorite : Icons.favorite_border,
              color: saved ? const Color(0xfff44336) : Colors.white,
              size: 24,
              shadows: const [Shadow(color: Colors.black26, blurRadius: 3)],
            ),
          ),
        ),
        Positioned(
          left: 16,
          right: 6,
          bottom: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                place.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  shadows: [Shadow(blurRadius: 4, color: Colors.black87)],
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white60,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, color: Color(0xffffc400), size: 24),
                    const SizedBox(width: 7),
                    Text(
                      place.rating.toStringAsFixed(1),
                      style: const TextStyle(color: Colors.black, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
