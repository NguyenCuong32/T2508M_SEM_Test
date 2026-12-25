import 'package:flutter/material.dart';

import 'controllers/home_controller.dart';
import 'pages/home_page.dart';
import 'services/place_service.dart';

void main() {
  runApp(const TascTravelApp());
}

/// Root application widget wiring [PlaceService] and [HomeController] into [HomePage].
class TascTravelApp extends StatefulWidget {
  const TascTravelApp({super.key});

  @override
  State<TascTravelApp> createState() => _TascTravelAppState();
}

class _TascTravelAppState extends State<TascTravelApp> {
  late final HomeController _homeController;

  @override
  void initState() {
    super.initState();
    final placeService = PlaceService();
    _homeController = HomeController(placeService: placeService);
  }

  @override
  void dispose() {
    _homeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TASC Travel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6B3CE9)),
        useMaterial3: true,
      ),
      home: HomePage(controller: _homeController),
    );
  }
}
