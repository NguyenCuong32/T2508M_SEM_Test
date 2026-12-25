import 'package:material_ui/material_ui.dart';

import '../models/place.dart';
import '../services/place_service.dart';
import '../widgets/place_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({required this.service, required this.onBook, super.key});

  final PlaceService service;
  final ValueChanged<String> onBook;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _searchController = TextEditingController();
  List<Place> _places = [];
  bool _isLoading = true;
  bool _showFavorites = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadPlaces();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadPlaces() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final places = await widget.service.getAllPlace();
      if (!mounted) return;
      setState(() {
        _places = places;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = 'Could not load destinations. Check the API connection.';
      });
    }
  }

  List<Place> get _visiblePlaces {
    final query = _searchController.text.trim().toLowerCase();
    return _places.where((place) {
      final matchesQuery = place.name.toLowerCase().contains(query) ||
          place.country.toLowerCase().contains(query);
      return matchesQuery && (!_showFavorites || place.isFavorite);
    }).toList();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF8F8FC),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showPlaceForm(),
          backgroundColor: const Color(0xFF7758D8),
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add_location_alt_outlined),
          label: const Text('Add place'),
        ),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),
            SliverToBoxAdapter(child: _buildCategories()),
            SliverToBoxAdapter(child: _buildSectionHeading()),
            if (_isLoading)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(36),
                  child: Center(
                      child:
                          CircularProgressIndicator(color: Color(0xFF7758D8))),
                ),
              )
            else if (_error != null)
              SliverToBoxAdapter(
                child: _MessageCard(
                  message: _error!,
                  actionLabel: 'Retry',
                  onAction: _loadPlaces,
                ),
              )
            else if (_visiblePlaces.isEmpty)
              SliverToBoxAdapter(
                child: _MessageCard(
                  message: _showFavorites
                      ? 'No saved destinations yet.'
                      : 'No destinations match your search.',
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                sliver: SliverGrid.builder(
                  itemCount: _visiblePlaces.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.83,
                  ),
                  itemBuilder: (context, index) {
                    final place = _visiblePlaces[index];
                    return PlaceCard(
                      place: place,
                      onFavorite: (favorite) => _setFavorite(place, favorite),
                      onAction: (action) => _handlePlaceAction(place, action),
                    );
                  },
                ),
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      );

  Widget _buildHeader() => Container(
        padding: const EdgeInsets.fromLTRB(24, 22, 24, 30),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF8D68EF), Color(0xFF7758D8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Hi Guy!',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('Where are you going next?',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.85))),
            const SizedBox(height: 24),
            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search your destination',
                hintStyle:
                    const TextStyle(color: Color(0xFF85859A), fontSize: 14),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF222239)),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                        icon: const Icon(Icons.close),
                      ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none),
              ),
            ),
          ],
        ),
      );

  Widget _buildCategories() {
    const categories = [
      (Icons.hotel_rounded, 'Hotels', Color(0xFFFFE9DE), Color(0xFFEF9368)),
      (Icons.flight_rounded, 'Flights', Color(0xFFFFE5E8), Color(0xFFE87887)),
      (Icons.explore_rounded, 'All', Color(0xFFE0F5F2), Color(0xFF54B7AA)),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 22, 24, 0),
      child: Row(
        children: [
          for (final category in categories)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => category.$2 == 'All'
                      ? setState(() => _showFavorites = false)
                      : widget.onBook(category.$2),
                  child: Column(
                    children: [
                      Container(
                        height: 58,
                        decoration: BoxDecoration(
                            color: category.$3,
                            borderRadius: BorderRadius.circular(16)),
                        child: Center(
                            child: Icon(category.$1,
                                color: category.$4, size: 25)),
                      ),
                      const SizedBox(height: 8),
                      Text(category.$2,
                          style: const TextStyle(
                              color: Color(0xFF222239),
                              fontSize: 12,
                              fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSectionHeading() => Padding(
        padding: const EdgeInsets.fromLTRB(24, 25, 24, 14),
        child: Row(
          children: [
            const Expanded(
              child: Text('Popular Destinations',
                  style: TextStyle(
                      color: Color(0xFF222239),
                      fontSize: 18,
                      fontWeight: FontWeight.w700)),
            ),
            FilterChip(
              label: const Text('Saved'),
              selected: _showFavorites,
              onSelected: (value) => setState(() => _showFavorites = value),
              avatar: const Icon(Icons.favorite, size: 15),
            ),
          ],
        ),
      );

  Future<void> _setFavorite(Place place, bool favorite) async {
    try {
      final updated = await widget.service.setFavorite(place, favorite);
      if (!mounted) return;
      setState(() {
        _places = _places
            .map((item) => item.id == updated.id ? updated : item)
            .toList();
      });
    } catch (_) {
      _showMessage('Could not update favorite. Please try again.');
    }
  }

  Future<void> _handlePlaceAction(Place place, PlaceCardAction action) async {
    if (action == PlaceCardAction.edit) {
      await _showPlaceForm(place: place);
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete destination?'),
        content: Text('Remove ${place.name} from the list?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await widget.service.deletePlace(place.id);
      if (!mounted) return;
      setState(() => _places.removeWhere((item) => item.id == place.id));
    } catch (_) {
      _showMessage('Could not delete destination. Please try again.');
    }
  }

  Future<void> _showPlaceForm({Place? place}) async {
    final nameController = TextEditingController(text: place?.name ?? '');
    final countryController = TextEditingController(text: place?.country ?? '');
    final imageController = TextEditingController(text: place?.imageUrl ?? '');
    final ratingController =
        TextEditingController(text: place?.rating.toString() ?? '4.8');
    final formKey = GlobalKey<FormState>();
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(place == null ? 'Add destination' : 'Edit destination'),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _formField(nameController, 'Name'),
                _formField(countryController, 'Country'),
                _formField(ratingController, 'Rating (0–5)', number: true),
                _formField(imageController, 'Image URL'),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          FilledButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(context, true);
                }
              },
              child: const Text('Save')),
        ],
      ),
    );
    if (saved != true) return;
    try {
      final values = {
        'name': nameController.text.trim(),
        'country': countryController.text.trim(),
        'rating': double.parse(ratingController.text),
        'imageUrl': imageController.text.trim(),
      };
      final updated = place == null
          ? await widget.service.createPlace(
              name: values['name'] as String,
              country: values['country'] as String,
              rating: values['rating'] as double,
              imageUrl: values['imageUrl'] as String,
            )
          : await widget.service.updatePlace(
              place: place,
              name: values['name'] as String,
              country: values['country'] as String,
              rating: values['rating'] as double,
              imageUrl: values['imageUrl'] as String,
            );
      if (!mounted) return;
      setState(() {
        if (place == null) {
          _places.add(updated);
        } else {
          _places = _places
              .map((item) => item.id == updated.id ? updated : item)
              .toList();
        }
      });
    } catch (_) {
      _showMessage('Could not save destination. Please check its details.');
    } finally {
      nameController.dispose();
      countryController.dispose();
      imageController.dispose();
      ratingController.dispose();
    }
  }

  TextFormField _formField(TextEditingController controller, String label,
          {bool number = false}) =>
      TextFormField(
        controller: controller,
        keyboardType: number
            ? const TextInputType.numberWithOptions(decimal: true)
            : null,
        decoration: InputDecoration(labelText: label),
        validator: (value) {
          if (value == null || value.trim().isEmpty) return 'Required';
          if (number) {
            final rating = double.tryParse(value);
            if (rating == null || rating < 0 || rating > 5) {
              return 'Enter a rating from 0 to 5';
            }
          }
          return null;
        },
      );

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}

class _MessageCard extends StatelessWidget {
  const _MessageCard({required this.message, this.actionLabel, this.onAction});

  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 24),
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: Column(
          children: [
            Text(message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFF85859A))),
            if (actionLabel != null) ...[
              const SizedBox(height: 8),
              TextButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      );
}
