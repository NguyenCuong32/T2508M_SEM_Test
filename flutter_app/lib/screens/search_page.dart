import 'package:material_ui/material_ui.dart';

import '../models/place.dart';
import '../services/place_service.dart';
import '../widgets/place_card.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({required this.service, super.key});

  final PlaceService service;

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _controller = TextEditingController();
  late Future<List<Place>> _places;
  bool _favoritesOnly = false;

  @override
  void initState() {
    super.initState();
    _places = widget.service.getAllPlace();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<List<Place>>(
        future: _places,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: FilledButton.icon(
                onPressed: () =>
                    setState(() => _places = widget.service.getAllPlace()),
                icon: const Icon(Icons.refresh),
                label: const Text('Retry loading destinations'),
              ),
            );
          }
          final places = (snapshot.data ?? const <Place>[]).where((place) {
            final query = _controller.text.trim().toLowerCase();
            final matchesText = place.name.toLowerCase().contains(query) ||
                place.country.toLowerCase().contains(query);
            return matchesText && (!_favoritesOnly || place.isFavorite);
          }).toList();
          return ListView(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
            children: [
              const Text('Explore destinations',
                  style: TextStyle(
                      color: Color(0xFF222239),
                      fontSize: 25,
                      fontWeight: FontWeight.w700)),
              const SizedBox(height: 18),
              TextField(
                controller: _controller,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search by place or country',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _controller.text.isEmpty
                      ? null
                      : IconButton(
                          onPressed: () {
                            _controller.clear();
                            setState(() {});
                          },
                          icon: const Icon(Icons.close),
                        ),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: FilterChip(
                  label: const Text('Saved places'),
                  avatar: const Icon(Icons.favorite, size: 16),
                  selected: _favoritesOnly,
                  onSelected: (value) => setState(() => _favoritesOnly = value),
                ),
              ),
              const SizedBox(height: 8),
              if (places.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(28),
                  child: Text('No destinations match your search.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFF85859A))),
                )
              else
                GridView.builder(
                  itemCount: places.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.83,
                  ),
                  itemBuilder: (context, index) => PlaceCard(
                    place: places[index],
                    onFavorite: (favorite) async {
                      try {
                        await widget.service
                            .setFavorite(places[index], favorite);
                        setState(() => _places = widget.service.getAllPlace());
                      } catch (_) {
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Could not update favorite.')),
                        );
                      }
                    },
                    onAction: (_) {},
                  ),
                ),
            ],
          );
        },
      );
}
