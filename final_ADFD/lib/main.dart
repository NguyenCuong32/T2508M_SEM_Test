import 'package:flutter/material.dart';
import 'core/constants/app_colors.dart';
import 'di/app_dependencies.dart';
import 'ui/home_page.dart';

void main() {
  final dependencies = AppDependencies.create();
  runApp(MyApp(dependencies: dependencies));
}

class MyApp extends StatelessWidget {
  final AppDependencies dependencies;

  const MyApp({super.key, required this.dependencies});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TASC Travel App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryPurple),
        useMaterial3: true,
      ),
      home: HomePage(
        controller: dependencies.placeController,
        bookingController: dependencies.bookingController,
        apiConfig: dependencies.apiConfig,
        isUsingFallbackApi: dependencies.isUsingFallbackApi,
      ),
    );
  }
}
