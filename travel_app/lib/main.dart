import 'package:flutter/material.dart';

import 'screens/home_page.dart';

void main() => runApp(const TravelApp());

class TravelApp extends StatelessWidget {
  const TravelApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Travel Vietnam',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      scaffoldBackgroundColor: Colors.white,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff6945dd)),
      useMaterial3: true,
    ),
    home: const HomePage(),
  );
}
