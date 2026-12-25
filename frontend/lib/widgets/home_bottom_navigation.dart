import 'package:material_ui/material_ui.dart';

class HomeBottomNavigation extends StatelessWidget {
  const HomeBottomNavigation({
    super.key,
    required this.saved,
    required this.onSelect,
  });
  final bool saved;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: saved ? 2 : 0,
      onDestinationSelected: onSelect,
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xffe6e0ff),
      height: 68,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
        NavigationDestination(
          icon: Icon(Icons.search_rounded),
          label: 'Search',
        ),
        NavigationDestination(
          icon: Icon(Icons.favorite_rounded),
          label: 'Saved',
        ),
      ],
    );
  }
}
