import 'package:flutter/material.dart';

/// Кастомные светлая и тёмная темы приложения
abstract final class AppTheme {
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.green,
      brightness: Brightness.light,
    ),
    // Цвет фона экранов
    scaffoldBackgroundColor: const Color(0xFFF5F7FA),
    // Цвет фона и текста AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.greenAccent,
      foregroundColor: Colors.black,
      elevation: 0,
    ),
    // Цвет основного текста
    textTheme: ThemeData.light().textTheme.apply(
          bodyColor: Colors.black87,
          displayColor: Colors.black87,
        ),
    // Цвет карточек
    cardTheme: const CardThemeData(color: Colors.white),
    // Цвет иконок
    iconTheme: const IconThemeData(color: Color(0xFF2E7D32)),
    listTileTheme: const ListTileThemeData(
      iconColor: Color(0xFF2E7D32),
      textColor: Colors.black87,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.greenAccent.shade100,
      indicatorColor: Colors.greenAccent.shade200,
    ),
    // Стиль ElevatedButton: цвет фона, цвет текста, форма
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );

  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.green,
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: const Color(0xFF121212),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1B5E20),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    textTheme: ThemeData.dark().textTheme.apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
    cardTheme: const CardThemeData(color: Color(0xFF1E1E1E)),
    iconTheme: const IconThemeData(color: Colors.greenAccent),
    listTileTheme: const ListTileThemeData(
      iconColor: Colors.greenAccent,
      textColor: Colors.white,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: Color(0xFF1B5E20),
      indicatorColor: Color(0xFF2E7D32),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.greenAccent,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );
}
