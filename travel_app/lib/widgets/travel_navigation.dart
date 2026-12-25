import 'package:flutter/material.dart';

class TravelNavigation extends StatelessWidget {
  const TravelNavigation({
    super.key,
    required this.index,
    required this.select,
  });
  final int index;
  final ValueChanged<int> select;
  static const items = [
    ('Home', Icons.home_rounded),
    ('Search', Icons.search),
    ('Saved', Icons.business_center),
    ('Photo credits', Icons.person),
  ];
  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: SizedBox(
      height: 72,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (final (i, item) in items.indexed)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Tooltip(
                message: item.$1,
                child: InkWell(
                  onTap: () => select(i),
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    height: 42,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: index == i
                          ? const Color(0xffebe9f7)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          item.$2,
                          size: 23,
                          color: index == i
                              ? const Color(0xff6356c8)
                              : const Color(0xffdcd9ef),
                        ),
                        if (index == i) ...[
                          const SizedBox(width: 4),
                          Text(
                            item.$1.toUpperCase(),
                            style: const TextStyle(
                              color: Color(0xff6356c8),
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
