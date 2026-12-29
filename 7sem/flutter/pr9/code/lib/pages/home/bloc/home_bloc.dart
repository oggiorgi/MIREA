import 'package:flutter/foundation.dart' show immutable, debugPrint;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/exercise_repository.dart';
import '../../../models/exercise.dart';

part 'home_event.dart';
part 'home_state.dart';

// @injectable: регистрируется в DI как factory (новый блок при каждом запросе)
@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  // Репозиторий приходит из DI-контейнера через конструктор
  final ExerciseRepository repository;

  HomeBloc(this.repository) : super(const HomeInitial()) {
    on<LoadExercisesEvent>(_onLoadExercises);
    on<SelectExerciseEvent>(_onSelectExercise);
    on<NextExerciseEvent>(_onNextExercise);
  }

  Future<void> _onLoadExercises(
    LoadExercisesEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    try {
      // Данные берутся из базы Drift через репозиторий
      final exercises = await repository.fetchExercises();
      emit(HomeLoaded(exercises));
    } catch (e) {
      debugPrint('Ошибка загрузки упражнений: $e');
      emit(const HomeError('Не удалось загрузить данные'));
    }
  }

  void _onSelectExercise(SelectExerciseEvent event, Emitter<HomeState> emit) {
    final current = state;
    if (current is HomeLoaded) {
      emit(HomeLoaded(current.exercises, selectedIndex: event.index));
    }
  }

  void _onNextExercise(NextExerciseEvent event, Emitter<HomeState> emit) {
    final current = state;
    if (current is HomeLoaded && current.exercises.isNotEmpty) {
      final next = (current.selectedIndex + 1) % current.exercises.length;
      emit(HomeLoaded(current.exercises, selectedIndex: next));
    }
  }
}
