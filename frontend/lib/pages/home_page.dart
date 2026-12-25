import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/place.dart';
import '../services/place_service.dart';
import '../widgets/category_item.dart';
import '../widgets/destination_grid.dart';
import '../widgets/home_bottom_navigation.dart';
import '../widgets/home_header.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.service = const PlaceService()});
  final PlaceService service;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final search = TextEditingController();
  final focus = FocusNode();
  final favorites = <String>{};
  late Future<List<Place>> places;
  Category category = Category.all;
  bool saved = false;
  bool ranked = false;
  bool writing = false;
  SharedPreferences? preferences;

  @override
  void initState() {
    super.initState();
    places = widget.service.getAllPlace();
    search.addListener(updateSearch);
    loadFavorites();
  }

  void updateSearch() => setState(() {});

  @override
  void dispose() {
    search.dispose();
    focus.dispose();
    super.dispose();
  }

  Future<void> loadFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!mounted) return;
      setState(() {
        preferences = prefs;
        favorites.addAll(prefs.getStringList('favorites') ?? []);
      });
    } catch (_) {
      if (mounted) showStorageError();
    }
  }

  void showStorageError() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Could not access saved places.')),
    );
  }

  Future<void> toggle(int id) async {
    final prefs = preferences;
    if (writing || prefs == null) return;
    writing = true;
    final next = {...favorites};
    if (!next.add('$id')) next.remove('$id');
    try {
      final ok = await prefs.setStringList('favorites', next.toList());
      if (!mounted) return;
      if (!ok) {
        showStorageError();
        return;
      }
      setState(() {
        favorites
          ..clear()
          ..addAll(next);
      });
    } catch (_) {
      if (mounted) showStorageError();
    } finally {
      writing = false;
    }
  }

  void navigate(int index) {
    if (index == 1) {
      focus.requestFocus();
      return;
    }
    focus.unfocus();
    search.clear();
    setState(() {
      saved = index == 2;
      category = Category.all;
      ranked = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: MediaQuery.viewInsetsOf(context).bottom > 0
          ? null
          : HomeBottomNavigation(saved: saved, onSelect: navigate),
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxHeight < 465;
            return Column(
              children: [
                HomeHeader(controller: search, focus: focus, compact: compact),
                if (!compact)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 6),
                    child: Row(
                      spacing: 12,
                      children: [
                        for (final item in Category.values)
                          CategoryItem(
                            item,
                            selected: item == category,
                            onTap: () {
                              focus.unfocus();
                              setState(() => category = item);
                            },
                          ),
                      ],
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          saved ? 'Saved Destinations' : 'Popular Destinations',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 17,
                            color: Color(0xff231e40),
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: ranked ? 'Original order' : 'Highest rated',
                        isSelected: ranked,
                        onPressed: () => setState(() => ranked = !ranked),
                        icon: Icon(
                          Icons.sort_rounded,
                          color: ranked ? Colors.deepPurple : null,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: DestinationGrid(
                    places: places,
                    onRetry: () {
                      setState(() {
                        places = widget.service.getAllPlace();
                      });
                    },
                    category: category,
                    query: search.text,
                    saved: saved,
                    favorites: favorites,
                    ranked: ranked,
                    onToggle: preferences == null ? null : toggle,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
