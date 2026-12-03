import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

/// Entry point: starts the SimpleTask app.
void main() {
  runApp(const SimpleTaskApp());
}

/// Root widget that applies the custom theme and opens the Home screen.
class SimpleTaskApp extends StatelessWidget {
  const SimpleTaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppTheme.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const HomeScreen(),
    );
  }
}
