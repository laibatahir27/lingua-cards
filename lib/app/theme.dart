import 'package:flutter/material.dart';

// Plain, neutral theme for now (no colors yet). Colors come in a later lab.
class AppTheme {
  static ThemeData get theme => _build(Brightness.light);

  // Dark theme: follows the phone setting (ThemeMode.system in main.dart).
  static ThemeData get darkTheme => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.grey,
          brightness: brightness,
        ),
        appBarTheme: const AppBarTheme(centerTitle: true),
      );
}
