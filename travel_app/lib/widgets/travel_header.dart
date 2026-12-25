import 'package:flutter/material.dart';

class TravelHeader extends StatelessWidget {
  const TravelHeader({
    super.key,
    required this.search,
    required this.focus,
    required this.refresh,
  });
  final TextEditingController search;
  final FocusNode focus;
  final VoidCallback refresh;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      const Positioned.fill(
        bottom: 8,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff8c66e6), Color(0xff6256ca)],
            ),
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(32)),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Hi Guy!',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Where are you going next?',
              style: TextStyle(fontSize: 12, color: Colors.white),
            ),
            const SizedBox(height: 44),
            TextField(
              controller: search,
              focusNode: focus,
              onChanged: (_) => refresh(),
              style: const TextStyle(fontSize: 14),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: 'Search your destination',
                hintStyle: const TextStyle(
                  color: Color(0xff646464),
                  fontSize: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Colors.black,
                  size: 21,
                ),
                suffixIcon: search.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          search.clear();
                          refresh();
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

class TravelCategories extends StatelessWidget {
  const TravelCategories({super.key, required this.onSelect});
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
    child: Row(
      spacing: 16,
      children: [
        for (final (label, icon, bg, fg) in const [
          ('Hotels', Icons.location_city, Color(0xfffbe8dc), Color(0xfff49d59)),
          ('Flights', Icons.flight, Color(0xfff9dfe0), Color(0xffef7779)),
          ('All', Icons.beach_access, Color(0xffd5f0ef), Color(0xff37b9b6)),
        ])
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => onSelect(label),
              child: Column(
                children: [
                  Container(
                    height: 66,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Transform.rotate(
                      angle: label == 'Flights' ? 0.65 : 0,
                      child: Icon(icon, color: fg, size: 21),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    label,
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ],
              ),
            ),
          ),
      ],
    ),
  );
}
