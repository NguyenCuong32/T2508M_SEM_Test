import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../constants/app_colors.dart';
import '../constants/app_styles.dart';
import '../models/place.dart';

class PlaceDetailPage extends StatefulWidget {
  final Place place;
  final VoidCallback onToggleFavorite;

  const PlaceDetailPage({
    super.key,
    required this.place,
    required this.onToggleFavorite,
  });

  @override
  State<PlaceDetailPage> createState() => _PlaceDetailPageState();
}

class _PlaceDetailPageState extends State<PlaceDetailPage> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.place.isFavorite;
  }

  void _handleFavoriteTap() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
    widget.onToggleFavorite();
  }

  @override
  Widget build(BuildContext context) {
    final place = widget.place;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppColors.primaryEnd,
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                onPressed: _handleFavoriteTap,
                icon: FaIcon(
                  _isFavorite
                      ? FontAwesomeIcons.solidHeart
                      : FontAwesomeIcons.heart,
                  color: _isFavorite ? AppColors.favoriteColor : Colors.white,
                  size: 20,
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(place.name),
              background: place.imageUrl.isNotEmpty
                  ? Image.network(
                      place.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(color: AppColors.primaryStart);
                      },
                    )
                  : Container(color: AppColors.primaryStart),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            const FaIcon(
                              FontAwesomeIcons.locationDot,
                              color: AppColors.primaryEnd,
                              size: 16,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                place.location,
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: AppColors.textSecondary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            const FaIcon(
                              FontAwesomeIcons.solidStar,
                              color: AppColors.starColor,
                              size: 14,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              place.rating.toStringAsFixed(1),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Chip(
                        label: Text('Featured'),
                        backgroundColor: Color(0x248F67E8),
                        labelStyle: TextStyle(
                          color: AppColors.primaryEnd,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Chip(
                        label: Text(place.category),
                        backgroundColor: const Color(0x248F67E8),
                        labelStyle: const TextStyle(
                          color: AppColors.primaryEnd,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '\$${place.price.toStringAsFixed(0)} / night',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryEnd,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('Overview', style: AppStyles.sectionTitle),
                  const SizedBox(height: 10),
                  Text(
                    place.description.isNotEmpty
                        ? place.description
                        : 'Explore ${place.name} with TASC Travel.',
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
