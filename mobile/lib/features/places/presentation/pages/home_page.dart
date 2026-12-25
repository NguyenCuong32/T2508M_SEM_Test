import 'package:material_ui/material_ui.dart';

import '../../data/place.dart';
import '../../data/place_api.dart';
import '../widgets/place_card.dart';

enum _Category {
  all('Tất cả', Icons.explore_outlined, Color(0xFFE8E1F5)),
  hotels('Khách sạn', Icons.hotel_outlined, Color(0xFFF7E7D9)),
  flights('Chuyến bay', Icons.flight_outlined, Color(0xFFDFEFED));

  const _Category(this.label, this.icon, this.background);

  final String label;
  final IconData icon;
  final Color background;
}

enum _Tab { home, search, saved }

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.api});

  final PlaceApi api;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Place>> _places = widget.api.getAllPlace();
  final _search = TextEditingController();
  final _searchFocus = FocusNode();
  final _scroll = ScrollController();
  final _saved = <String>{};

  _Category _category = _Category.all;
  _Tab _tab = _Tab.home;

  @override
  void dispose() {
    _search.dispose();
    _searchFocus.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _selectTab(int index) {
    setState(() {
      _tab = _Tab.values[index];
      if (_tab == _Tab.home) {
        _search.clear();
        _category = _Category.all;
      }
    });
    if (_scroll.hasClients) _scroll.jumpTo(0);

    if (_tab == _Tab.search) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _tab == _Tab.search) _searchFocus.requestFocus();
      });
    } else {
      _searchFocus.unfocus();
    }
  }

  void _toggleSaved(String id) {
    setState(() {
      if (!_saved.add(id)) _saved.remove(id);
    });
  }

  Future<void> _reload() async {
    final request = widget.api.getAllPlace();
    setState(() => _places = request);
    try {
      await request;
    } catch (_) {
      // FutureBuilder displays the error and retry action.
    }
  }

  String _normalize(String value) {
    const groups = <String, String>{
      'a': 'àáạảãâầấậẩẫăằắặẳẵ',
      'd': 'đ',
      'e': 'èéẹẻẽêềếệểễ',
      'i': 'ìíịỉĩ',
      'o': 'òóọỏõôồốộổỗơờớợởỡ',
      'u': 'ùúụủũưừứựửữ',
      'y': 'ỳýỵỷỹ',
    };
    var result = value.toLowerCase().trim();
    for (final entry in groups.entries) {
      result = result.replaceAll(RegExp('[${entry.value}]'), entry.key);
    }
    return result;
  }

  List<Place> _visiblePlaces(List<Place> places) {
    if (_tab == _Tab.saved) {
      return places.where((place) => _saved.contains(place.id)).toList();
    }

    final query = _normalize(_search.text);
    return places.where((place) {
      final matchesCategory =
          _category == _Category.all ||
          place.categories.contains(_category.name);
      final matchesSearch = _normalize('${place.name} ${place.location}')
          .contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  Widget _buildHeader() {
    final isSaved = _tab == _Tab.saved;

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF50418B),
        borderRadius: BorderRadius.all(Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.explore_rounded, color: Color(0xFFE0D5FF), size: 20),
              SizedBox(width: 8),
              Text(
                'TASC Travel',
                style: TextStyle(
                  color: Color(0xFFF1ECFF),
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 17),
          Text(
            isSaved ? 'Điểm đến đã lưu' : 'Bạn muốn đi đâu?',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 29,
              height: 1.16,
              letterSpacing: -0.65,
            ),
          ),
          if (!isSaved) ...[
            const SizedBox(height: 16),
            TextField(
              controller: _search,
              focusNode: _searchFocus,
              textInputAction: TextInputAction.search,
              onChanged: (_) => setState(() {}),
              onSubmitted: (_) => _searchFocus.unfocus(),
              decoration: InputDecoration(
                hintText: 'Tìm điểm đến',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _search.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Xóa tìm kiếm',
                        onPressed: () => setState(_search.clear),
                        icon: const Icon(Icons.close_rounded),
                      ),
                filled: true,
                fillColor: Colors.white,
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(13)),
                  borderSide: BorderSide.none,
                ),
                isDense: true,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final category in _Category.values)
          ChoiceChip(
            avatar: Icon(category.icon, size: 17),
            label: Text(category.label),
            selected: _category == category,
            selectedColor: category.background,
            backgroundColor: Colors.white,
            side: BorderSide(
              color: _category == category
                  ? Colors.transparent
                  : const Color(0xFFE6E2ED),
            ),
            showCheckmark: false,
            onSelected: (_) => setState(() => _category = category),
          ),
      ],
    );
  }

  Widget _message(String message, {Widget? action}) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message, textAlign: TextAlign.center),
              if (action != null) ...[const SizedBox(height: 12), action],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResults(AsyncSnapshot<List<Place>> snapshot) {
    if (snapshot.connectionState != ConnectionState.done) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (snapshot.hasError) {
      return _message(
        'Không tải được điểm đến. Hãy kiểm tra kết nối.',
        action: FilledButton(onPressed: _reload, child: const Text('Thử lại')),
      );
    }

    final places = _visiblePlaces(snapshot.data ?? const []);
    if (places.isEmpty) {
      final message = _tab == _Tab.saved
          ? 'Bạn chưa lưu điểm đến nào.'
          : 'Không tìm thấy điểm đến.';
      return _message(message);
    }

    return SliverGrid.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: switch (MediaQuery.sizeOf(context).width) {
          >= 960 => 4,
          >= 650 => 3,
          _ => 2,
        },
        mainAxisExtent: 218,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
      ),
      itemCount: places.length,
      itemBuilder: (context, index) {
        final place = places[index];
        return PlaceCard(
          key: ValueKey(place.id),
          place: place,
          isSaved: _saved.contains(place.id),
          onSaved: () => _toggleSaved(place.id),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1080),
            child: RefreshIndicator(
              onRefresh: _reload,
              child: FutureBuilder(
                future: _places,
                builder: (context, snapshot) => CustomScrollView(
                  controller: _scroll,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                      sliver: SliverToBoxAdapter(child: _buildHeader()),
                    ),
                    if (_tab != _Tab.saved)
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 18, 16, 10),
                        sliver: SliverToBoxAdapter(child: _buildFilters()),
                      ),
                    if (_tab != _Tab.saved)
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                        sliver: SliverToBoxAdapter(
                          child: Text(
                            _search.text.trim().isEmpty
                                ? 'Điểm đến phổ biến'
                                : 'Kết quả tìm kiếm',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ),
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        16,
                        _tab == _Tab.saved ? 18 : 0,
                        16,
                        20,
                      ),
                      sliver: _buildResults(snapshot),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab.index,
        onDestinationSelected: _selectTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Trang chủ',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_rounded),
            label: 'Tìm kiếm',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border_rounded),
            selectedIcon: Icon(Icons.favorite_rounded),
            label: 'Đã lưu',
          ),
        ],
      ),
    );
  }
}
