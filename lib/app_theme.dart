import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData getTheme(bool isDarkMode) {
    return ThemeData(
      brightness: isDarkMode ? Brightness.dark : Brightness.light,
      primarySwatch: Colors.deepPurple,
      scaffoldBackgroundColor:
          isDarkMode ? Colors.black : Colors.grey.shade200,
      textTheme: TextTheme(
        bodyMedium: TextStyle(
          fontSize: 20,
          color: isDarkMode ? Colors.white : Colors.black,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
