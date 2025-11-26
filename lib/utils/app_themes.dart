import 'package:flutter/material.dart';

class AppThemes {
  // Color palette
  static const Color primaryOrange = Color(0xFFFF6B35);
  static const Color darkOrange = Color(0xFFE55A2B);
  static const Color lightOrange = Color(0xFFFF8A65);
  static const Color darkGray = Color(0xFF2C3E50);
  static const Color lightGray = Color(0xFF7F8C8D);
  static const Color backgroundColor = Color(0xFFF8F9FA);

  static final light = ThemeData(
    primaryColor: primaryOrange,
    scaffoldBackgroundColor: Colors.white,
    brightness: Brightness.light,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: darkGray,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: darkGray,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryOrange,
      primary: primaryOrange,
      secondary: darkOrange,
      brightness: Brightness.light,
      surface: Colors.white,
      onSurface: darkGray,
      onPrimary: Colors.white,
    ),
    cardColor: Colors.white,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryOrange,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: lightGray,
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: primaryOrange,
      unselectedItemColor: lightGray,
      elevation: 8,
    ),
  );
}