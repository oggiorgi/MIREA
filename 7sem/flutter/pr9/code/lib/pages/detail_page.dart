import 'package:flutter/material.dart';

import '../models/exercise.dart';
import '../theme/theme_toggle_action.dart';
import '../widgets/app_nav_bar.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Выбранное упражнение передано в аргументах маршрута
    final item = ModalRoute.of(context)!.settings.arguments as Exercise;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          item.title.toUpperCase(),
          style: const TextStyle(
            fontFamily: 'BebasNeue',
            fontSize: 26,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        actions: const [
          ThemeToggleAction(), // переключатель темы
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  item.image,
                  height: 240,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              item.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              item.description,
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppNavBar(currentIndex: 0),
    );
  }
}
