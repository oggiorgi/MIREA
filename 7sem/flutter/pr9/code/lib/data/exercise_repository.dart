import 'package:injectable/injectable.dart';

import '../models/exercise.dart';
import 'app_database.dart' as db;

/// Репозиторий: посредник между BLoC и базой данных.
/// Преобразует записи Drift (ExerciseRow) в модель приложения (Exercise).
@lazySingleton
class ExerciseRepository {
  final db.AppDatabase _db;

  ExerciseRepository(this._db);

  // Read: все упражнения
  Future<List<Exercise>> fetchExercises() async {
    final List<db.ExerciseRow> rows = await _db.select(_db.exercises).get();

    return rows
        .map(
          (row) => Exercise(
            id: row.id,
            title: row.title,
            description: row.description,
            iconName: row.iconName,
            imagePath: row.imagePath,
          ),
        )
        .toList();
  }

  // Create: добавить упражнение
  Future<int> addExercise({
    required String title,
    required String description,
    String iconName = 'fitness_center',
    required String imagePath,
  }) {
    return _db.into(_db.exercises).insert(
          db.ExercisesCompanion.insert(
            title: title,
            description: description,
            iconName: iconName,
            imagePath: imagePath,
          ),
        );
  }

  // Delete: удалить упражнение по id
  Future<int> deleteExercise(int id) {
    return (_db.delete(_db.exercises)..where((t) => t.id.equals(id))).go();
  }
}
