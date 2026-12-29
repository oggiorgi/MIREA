part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {
  const HomeEvent();
}

// Событие: загрузить список упражнений
final class LoadExercisesEvent extends HomeEvent {
  const LoadExercisesEvent();
}

// Событие: выбрать упражнение по индексу (нажатие на карточку)
final class SelectExerciseEvent extends HomeEvent {
  final int index;
  const SelectExerciseEvent(this.index);
}

// Событие: выбрать следующее упражнение (нажатие на изображение)
final class NextExerciseEvent extends HomeEvent {
  const NextExerciseEvent();
}
