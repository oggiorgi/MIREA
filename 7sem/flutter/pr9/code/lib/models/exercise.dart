import 'package:flutter/material.dart';

/// Модель приложения: упражнение (не зависит от Drift).
class Exercise {
  final int id;
  final String title;
  final String description;
  final String iconName;
  final String imagePath;

  const Exercise({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    required this.imagePath,
  });

  // В БД хранится имя иконки (строка), по нему выбирается константная иконка
  static const Map<String, IconData> _icons = {
    'fitness_center': Icons.fitness_center,
    'accessibility_new': Icons.accessibility_new,
    'sports_gymnastics': Icons.sports_gymnastics,
    'sports_handball': Icons.sports_handball,
    'sports_kabaddi': Icons.sports_kabaddi,
  };

  IconData get icon => _icons[iconName] ?? Icons.fitness_center;

  // Путь к изображению (для использования в интерфейсе)
  String get image => imagePath;
}
