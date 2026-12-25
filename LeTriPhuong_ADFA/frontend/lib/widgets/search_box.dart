import 'package:flutter/material.dart';

class SearchBox extends StatelessWidget {
  const SearchBox({super.key, required this.controller});

  static const double height = 52;

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 4,
      shadowColor: Colors.black26,
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: height,
        child: Center(
          child: ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, value, _) => TextField(
              controller: controller,
              textInputAction: TextInputAction.search,
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                hintText: 'Search your destination',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: value.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        onPressed: controller.clear,
                        icon: const Icon(Icons.close),
                      ),
                border: InputBorder.none,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
