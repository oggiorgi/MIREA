import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

// Файл, который создаст кодогенератор Drift
part 'app_database.g.dart';

/// Таблица упражнений.
/// DataClassName задаёт имя класса записи, чтобы не было конфликта с моделью Exercise.
@DataClassName('ExerciseRow')
class Exercises extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get iconName => text()();
  TextColumn get imagePath => text()();
}

/// Drift-база данных (регистрируется в DI как lazySingleton).
@lazySingleton
@DriftDatabase(tables: [Exercises])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'strength_training'));

  @override
  int get schemaVersion => 1;

  /// Стратегия миграций и первоначальное заполнение
  @override
  MigrationStrategy get migration => MigrationStrategy(
        // Вызывается один раз при первом создании базы
        onCreate: (m) async {
          await m.createAll();

          // Первоначальное заполнение (раньше это был список в mock/)
          await batch((batch) {
            batch.insertAll(exercises, [
              ExercisesCompanion.insert(
                title: 'Жим лёжа',
                description: 'Грудные мышцы, трицепс, передние дельты',
                iconName: 'fitness_center',
                imagePath: 'assets/images/exercise1.png',
              ),
              ExercisesCompanion.insert(
                title: 'Приседания',
                description: 'Квадрицепсы, ягодицы, мышцы кора',
                iconName: 'accessibility_new',
                imagePath: 'assets/images/exercise2.png',
              ),
              ExercisesCompanion.insert(
                title: 'Тяга штанги',
                description: 'Широчайшие мышцы спины, бицепс',
                iconName: 'sports_gymnastics',
                imagePath: 'assets/images/exercise3.png',
              ),
              ExercisesCompanion.insert(
                title: 'Подъём гантелей',
                description: 'Бицепс и мышцы предплечий',
                iconName: 'sports_handball',
                imagePath: 'assets/images/exercise4.png',
              ),
              ExercisesCompanion.insert(
                title: 'Французский жим',
                description: 'Трицепс, локтевые суставы',
                iconName: 'sports_kabaddi',
                imagePath: 'assets/images/exercise5.png',
              ),
            ]);
          });
        },

        // Вызывается при увеличении schemaVersion (пока версия 1, изменений нет)
        onUpgrade: (m, from, to) async {
          // Пример: if (from < 2) { await m.addColumn(exercises, exercises.newColumn); }
        },
      );
}
