import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/exercise.dart';
import '../../routes.dart';
import '../../theme/theme_toggle_action.dart';
import '../../widgets/app_nav_bar.dart';
import 'bloc/home_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _imagesController = ScrollController();

  static const double _imageSize = 150;
  static const double _imageGap = 12;

  @override
  void dispose() {
    _imagesController.dispose();
    super.dispose();
  }

  // Прокрутка списка изображений к выбранному элементу
  void _scrollToImage(int index) {
    if (_imagesController.hasClients) {
      final target = index * (_imageSize + _imageGap);
      _imagesController.animateTo(
        target.clamp(0.0, _imagesController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget _buildCard(
    BuildContext context,
    List<Exercise> items,
    int index,
    int selectedIndex,
  ) {
    final item = items[index];
    final selected = index == selectedIndex;
    return Card(
      margin: EdgeInsets.zero,
      color: selected ? Theme.of(context).colorScheme.primaryContainer : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(item.icon),
        title: Text(item.title),
        subtitle: Text(
          item.description,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        onTap: () {
          // Событие в блок отправляется из UI
          context.read<HomeBloc>().add(SelectExerciseEvent(index));
          // Переход на экран детализации выбранного пункта
          Navigator.pushNamed(context, Routes.detail, arguments: item);
        },
      ),
    );
  }

  // Основное содержимое экрана для состояния HomeLoaded
  Widget _buildLoaded(BuildContext context, HomeLoaded state) {
    final items = state.exercises;
    final selectedIndex = state.selectedIndex;

    // Адаптивный дизайн
    final width = MediaQuery.sizeOf(context).width;
    final bool isWide = width > 600;
    final bool isDesktopOrWeb = kIsWeb ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.linux;
    // Вертикальные отступы между элементами: больше для десктопа и веба
    final double vGap = isDesktopOrWeb ? 24 : 8;

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(24, 16, 24, 4),
          child: Text(
            'Силовые тренировки',
            textAlign: TextAlign.center,
            style: TextStyle(fontFamily: 'BebasNeue', fontSize: 26),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Text(
            'Приложение для учёта, анализа '
            'и совместного планирования '
            'силовых тренировок.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
        ),
        SizedBox(height: vGap),
        SizedBox(
          height: _imageSize,
          child: Center(
            child: ListView.separated(
              controller: _imagesController,
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: items.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(width: _imageGap),
              itemBuilder: (context, index) {
                final selected = index == selectedIndex;
                return GestureDetector(
                  // Нажатие на изображение - событие "следующее упражнение"
                  onTap: () =>
                      context.read<HomeBloc>().add(const NextExerciseEvent()),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: _imageSize,
                    height: _imageSize,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selected
                            ? Theme.of(context).colorScheme.primary
                            : Colors.transparent,
                        width: 3,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(17),
                      child: Image.asset(
                        items[index].image,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        SizedBox(height: vGap),
        Expanded(
          // Ширина экрана больше 600 - карточки в 2 столбца (GridView)
          child: isWide
              ? GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: vGap,
                    mainAxisExtent: 96,
                  ),
                  itemCount: items.length,
                  itemBuilder: (context, index) =>
                      _buildCard(context, items, index, selectedIndex),
                )
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: items.length,
                  separatorBuilder: (context, index) =>
                      SizedBox(height: vGap),
                  itemBuilder: (context, index) =>
                      _buildCard(context, items, index, selectedIndex),
                ),
        ),
        const Divider(height: 1),
        const Padding(
          padding: EdgeInsets.all(12),
          child: Text(
            'Олефиров Георгий Гурамович\n'
            'Группа: ИКБО-65-23',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Силовые тренировки',
          style: TextStyle(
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
      // BlocConsumer = BlocListener + BlocBuilder
      body: BlocConsumer<HomeBloc, HomeState>(
        // Побочный эффект (прокрутка) - только при смене выбранного элемента
        listenWhen: (previous, current) =>
            previous is HomeLoaded &&
            current is HomeLoaded &&
            previous.selectedIndex != current.selectedIndex,
        listener: (context, state) {
          if (state is HomeLoaded) {
            _scrollToImage(state.selectedIndex);
          }
        },
        // Перестройка UI при изменении состояния
        builder: (context, state) {
          switch (state) {
            case HomeInitial():
              return const Center(child: Text('Данные ещё не загружены'));

            case HomeLoading():
              return const Center(child: CircularProgressIndicator());

            case HomeError(:final message):
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(message),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context
                          .read<HomeBloc>()
                          .add(const LoadExercisesEvent()),
                      child: const Text('Повторить'),
                    ),
                  ],
                ),
              );

            case HomeLoaded():
              if (state.exercises.isEmpty) {
                return const Center(child: Text('Список пуст'));
              }
              return _buildLoaded(context, state);
          }
        },
      ),
      bottomNavigationBar: const AppNavBar(currentIndex: 0),
    );
  }
}
