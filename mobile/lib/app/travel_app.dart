import 'package:material_ui/material_ui.dart';

import '../features/places/data/place_api.dart';
import '../features/places/presentation/pages/home_page.dart';

class TravelApp extends StatelessWidget {
  const TravelApp({super.key, required this.api});

  final PlaceApi api;

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF50418B);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TASC Travel',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: purple, primary: purple),
        scaffoldBackgroundColor: const Color(0xFFF8F7FA),
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: Color(0xFFECE6F8),
          elevation: 0,
          height: 64,
        ),
      ),
      home: HomePage(api: api),
    );
  }
}
