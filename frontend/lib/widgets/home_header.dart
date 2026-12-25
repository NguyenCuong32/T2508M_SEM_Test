import 'package:material_ui/material_ui.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.controller,
    required this.focus,
    required this.compact,
  });
  final TextEditingController controller;
  final FocusNode focus;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: compact ? 46 : 136,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff895ce6), Color(0xff5142bd)],
            ),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
          ),
        ),
        if (!compact)
          Positioned(
            top: 12,
            right: 28,
            child: Transform.rotate(
              angle: 0.65,
              child: const Icon(
                Icons.airplanemode_active,
                size: 74,
                color: Color(0x35ffffff),
              ),
            ),
          ),
        if (!compact)
          const Padding(
            padding: EdgeInsets.fromLTRB(22, 16, 0, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hi Guy!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Where are you going next?',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),
        Container(
          margin: EdgeInsets.fromLTRB(20, compact ? 8 : 94, 20, 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: Color(0x186140af),
                blurRadius: 20,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            focusNode: focus,
            textInputAction: TextInputAction.search,
            style: const TextStyle(fontSize: 14),
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: 'Search your destination',
              prefixIcon: const Icon(Icons.search, color: Color(0xff6252cc)),
              suffixIcon: controller.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear',
                      onPressed: controller.clear,
                      icon: const Icon(Icons.close),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
