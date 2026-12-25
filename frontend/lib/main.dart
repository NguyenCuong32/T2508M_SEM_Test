import 'package:flutter/material.dart';

import 'pages/home_page.dart';

void main() {
  runApp(const TravelPlacesApp());
}

class TravelPlacesApp extends StatelessWidget {
  const TravelPlacesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel Places',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F8FC),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF725CE4)),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}
