import 'package:flutter/material.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: const Color(0xFF003366),
  scaffoldBackgroundColor: const Color(0xFFF8F9FA),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFFFFFFF),
    foregroundColor: Color(0xFF212529),
  ),
  cardTheme: const CardThemeData(
    color: Color(0xFFFFFFFF),
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Color(0xFF212529)),
    bodyMedium: TextStyle(color: Color(0xFF212529)),
    titleLarge: TextStyle(color: Color(0xFF212529)),
    titleMedium: TextStyle(color: Color(0xFF212529)),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF003366),
    ),
  ),
);

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: const Color(0xFF4A90E2),
  scaffoldBackgroundColor: const Color(0xFF121212),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1E1E1E),
    foregroundColor: Color(0xFFEAEAEA),
  ),
  cardTheme: const CardThemeData(
    color: Color(0xFF1E1E1E),
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Color(0xFFEAEAEA)),
    bodyMedium: TextStyle(color: Color(0xFFEAEAEA)),
    titleLarge: TextStyle(color: Color(0xFFEAEAEA)),
    titleMedium: TextStyle(color: Color(0xFFEAEAEA)),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF4A90E2),
    ),
  ),
);
