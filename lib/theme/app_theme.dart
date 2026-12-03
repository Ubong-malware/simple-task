import 'package:flutter/material.dart';

/// App-wide colours and Material theme for SimpleTask:
/// deep indigo with amber accents instead of Flutter's default purple.
class AppTheme {
  AppTheme._();

  static const String appName = 'SimpleTask';

  static const Color indigo = Color(0xFF3D348B);
  static const Color indigoDark = Color(0xFF2A2366);
  static const Color amber = Color(0xFFF7B801);
  static const Color lavenderMist = Color(0xFFF4F1FB);
  static const Color ink = Color(0xFF1F1B3A);
  static const Color error = Color(0xFFC62828);

  /// Soft gradient painted behind the Home screen.
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF4F1FB), Color(0xFFE4DEF7)],
  );

  /// Builds the Material 3 theme used on every screen.
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: indigo,
      primary: indigo,
      onPrimary: Colors.white,
      secondary: amber,
      onSecondary: ink,
      surface: lavenderMist,
      error: error,
    );

    // Pill-shaped amber buttons are the custom button style for this app.
    final pillShape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(30));

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: lavenderMist,
      appBarTheme: const AppBarTheme(
        backgroundColor: indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: amber,
        foregroundColor: ink,
        shape: pillShape,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: amber,
          foregroundColor: ink,
          shape: pillShape,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: indigo,
          side: const BorderSide(color: indigo, width: 1.5),
          shape: pillShape,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: indigo, width: 2),
        ),
      ),
    );
  }
}
