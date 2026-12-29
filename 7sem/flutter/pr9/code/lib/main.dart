import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'di/di.dart';
import 'pages/detail_page.dart';
import 'pages/home/bloc/home_bloc.dart';
import 'pages/home/home_page.dart';
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/profile_page.dart';
import 'pages/register_page.dart';
import 'routes.dart';
import 'theme/app_theme.dart';
import 'theme/theme_cubit.dart';
import 'user_data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Регистрация зависимостей (база данных, репозиторий, блок)
  setupDI();
  await UserData.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ThemeCubit берётся из DI и доступен всему приложению
    return BlocProvider(
      create: (_) => getIt<ThemeCubit>(),
      // BlocBuilder перестраивает MaterialApp при смене ThemeMode
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Силовые тренировки',
            theme: AppTheme.light, // светлая тема
            darkTheme: AppTheme.dark, // тёмная тема
            themeMode: themeMode, // сюда передаётся состояние Cubit
            initialRoute: Routes.loading,
            routes: {
              Routes.loading: (context) => const LoadingPage(),
              Routes.login: (context) => const LoginPage(),
              Routes.register: (context) => const RegisterPage(),
              // HomeBloc берётся из DI-контейнера
              Routes.home: (context) => BlocProvider(
                    create: (_) =>
                        getIt<HomeBloc>()..add(const LoadExercisesEvent()),
                    child: const HomePage(),
                  ),
              Routes.detail: (context) => const DetailPage(),
              Routes.profile: (context) => const ProfilePage(),
            },
          );
        },
      ),
    );
  }
}
