import 'package:flutter/material.dart';

import 'pages/home_page.dart';

void main() {
  runApp(const TascTravelApp());
}

/// Root widget of the TASC Travel Mobile App.
class TascTravelApp extends StatelessWidget {
  const TascTravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TASC Travel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6357CC),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F9FC),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
