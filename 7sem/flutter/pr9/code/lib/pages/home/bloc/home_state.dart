part of 'home_bloc.dart';

@immutable
sealed class HomeState {
  const HomeState();
}

// Ничего не загружено
final class HomeInitial extends HomeState {
  const HomeInitial();
}

// Идёт загрузка
final class HomeLoading extends HomeState {
  const HomeLoading();
}

// Успешная загрузка: список упражнений и индекс выбранного
final class HomeLoaded extends HomeState {
  final List<Exercise> exercises;
  final int selectedIndex;
  const HomeLoaded(this.exercises, {this.selectedIndex = 0});
}

// Ошибка при загрузке
final class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
}
