import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'home_page.dart';

void main() {
  runApp(const PowerCostApp());
}

class PowerCostApp extends StatelessWidget {
  const PowerCostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Power Cost Calculator',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.navy),
      ),
      home: const HomePage(),
    );
  }
}
