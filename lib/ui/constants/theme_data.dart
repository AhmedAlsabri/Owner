import 'package:flutter/material.dart';

class Styles {
  static const MaterialColor _primaryColor = Colors.deepPurple;

  static ThemeData getThemeData(bool isDarkTheme) {
    return isDarkTheme ? darkTheme : lightTheme;
  }

  static ThemeData lightTheme = ThemeData(
    fontFamily: 'Cairo', // تحديد الخط الافتراضي
    primarySwatch: _primaryColor,
    primaryColor: _primaryColor,
    colorScheme: ColorScheme.light(
      primary: _primaryColor,
      secondary: _primaryColor,
      tertiary: Colors.grey[700],
    ),
    primaryIconTheme: const IconThemeData(color: _primaryColor),
    scaffoldBackgroundColor: Colors.grey[50],
    canvasColor: Colors.white,
    unselectedWidgetColor: Colors.grey[600],
    cardColor: Colors.white,
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: TextStyle(color: Colors.grey[500]),
      hintStyle: TextStyle(color: Colors.grey[500]),
    ),
    textTheme: TextTheme(
      bodyLarge: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.black),
      bodyMedium: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Colors.grey[800]),
      headlineSmall: TextStyle(
          fontFamily: 'Cairo',
          color: Colors.grey[900],
          fontSize: 16,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.8),
      headlineMedium: const TextStyle(
          fontFamily: 'Cairo',
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.w600),
      headlineLarge: const TextStyle(
          fontFamily: 'Cairo',
          color: _primaryColor,
          fontWeight: FontWeight.w600),
      titleLarge:
          TextStyle(fontFamily: 'Cairo', color: Colors.grey[700], fontSize: 14),
      titleMedium: TextStyle(fontFamily: 'Cairo', color: Colors.grey[700]),
      titleSmall: TextStyle(
          fontFamily: 'Cairo',
          color: Colors.grey[600],
          fontWeight: FontWeight.normal),
      labelSmall: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 12.0,
          color: Colors.grey[600],
          letterSpacing: 1),
      bodySmall:
          TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey[600]),
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0.0,
      iconTheme: IconThemeData(color: _primaryColor),
    ),
    iconTheme: IconThemeData(color: Colors.grey[700]),
  );

  static ThemeData darkTheme = ThemeData(
    fontFamily: 'Cairo', // تحديد الخط الافتراضي
    primarySwatch: _primaryColor,
    primaryColor: _primaryColor,
    colorScheme: ColorScheme.dark(
      secondary: _primaryColor,
      tertiary: Colors.grey[600],
    ),
    primaryIconTheme: const IconThemeData(color: _primaryColor),
    scaffoldBackgroundColor: const Color(0xFF151515),
    cardColor: Colors.black,
    canvasColor: Colors.black,
    secondaryHeaderColor: Colors.grey[300],
    unselectedWidgetColor: Colors.grey[300],
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: TextStyle(color: Colors.grey[500]),
      hintStyle: TextStyle(color: Colors.grey[500]),
    ),
    textTheme: TextTheme(
      bodyLarge: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.white),
      bodyMedium: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Colors.grey[400]),
      headlineSmall: TextStyle(
          fontFamily: 'Cairo',
          color: Colors.grey[200],
          fontSize: 16,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.8),
      headlineMedium: const TextStyle(
          fontFamily: 'Cairo',
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600),
      headlineLarge: const TextStyle(
          fontFamily: 'Cairo',
          color: _primaryColor,
          fontWeight: FontWeight.w600),
      titleLarge:
          TextStyle(fontFamily: 'Cairo', color: Colors.grey[300], fontSize: 14),
      titleMedium: TextStyle(fontFamily: 'Cairo', color: Colors.grey[300]),
      titleSmall: TextStyle(
          fontFamily: 'Cairo',
          color: Colors.grey[350],
          fontWeight: FontWeight.normal),
      labelSmall: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 12.0,
          color: Colors.grey[500],
          letterSpacing: 1),
      bodySmall:
          TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey[400]),
    ),
    appBarTheme: const AppBarTheme(elevation: 0.0),
    iconTheme: IconThemeData(color: Colors.grey[300]),
  );
}
