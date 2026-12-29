import 'package:flutter/material.dart';

import '../routes.dart';

/// Нижняя панель навигации (NavigationBar): Главная и Профиль.
/// currentIndex: 0 - основной экран (и экран детализации), 1 - профиль.
class AppNavBar extends StatelessWidget {
  final int currentIndex;

  const AppNavBar({super.key, required this.currentIndex});

  void _onSelected(BuildContext context, int index) {
    if (index == 0) {
      // Возврат на основной экран (он всегда лежит в основании стека)
      Navigator.popUntil(
        context,
        (route) => route.settings.name == Routes.home,
      );
    } else if (currentIndex != 1) {
      // Переход в профиль поверх основного экрана
      Navigator.pushNamedAndRemoveUntil(
        context,
        Routes.profile,
        (route) => route.settings.name == Routes.home,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
      selectedIndex: currentIndex,
      onDestinationSelected: (index) => _onSelected(context, index),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined, size: 32),
          selectedIcon: Icon(Icons.home, size: 32),
          label: 'Главная',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline, size: 32),
          selectedIcon: Icon(Icons.person, size: 32),
          label: 'Профиль',
        ),
      ],
    );
  }
}
