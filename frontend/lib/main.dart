import 'package:material_ui/material_ui.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const TascTravelApp());
}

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
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
