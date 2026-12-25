import 'package:material_ui/material_ui.dart';

import 'pages/home_page.dart';

void main() => runApp(const TravelApp());

class TravelApp extends StatelessWidget {
  const TravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xff6656ce),
        scaffoldBackgroundColor: const Color(0xfffafafa),
      ),
      home: const HomePage(),
    );
  }
}
