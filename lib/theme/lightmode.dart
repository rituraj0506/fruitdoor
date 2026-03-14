import 'package:flutter/material.dart';

ThemeData lightMode = ThemeData(
  brightness: Brightness.light,

  colorScheme: ColorScheme.light(
    primary: Color(0xFF4CAF50),      // Fresh Green (main brand)
    secondary: Color(0xFFA5D6A7),    // Light leaf green
    surface: Colors.white,           // Cards
    background: Color(0xFFF6FBEF),   // Soft cream background
    tertiary: Color(0xFFFFE082),     // Fruit yellow accent
    inversePrimary: Color(0xFF1B5E20), // Dark green
  ),

  scaffoldBackgroundColor: Color(0xFFF6FBEF),

  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xFFF6FBEF),
    elevation: 0,
    iconTheme: IconThemeData(color: Color(0xFF1B5E20)),
    titleTextStyle: TextStyle(
      color: Color(0xFF1B5E20),
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFF4CAF50),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  ),

  cardColor: Colors.white,
);
