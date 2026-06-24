import '../../domain/entities/meal_entity.dart';
import '../../domain/repositories/meal_repository.dart';
import '../datasources/meal_local_datasource.dart';

class MealRepositoryImpl implements MealRepository {
  MealRepositoryImpl(this._localDataSource);

  final MealLocalDataSource _localDataSource;

  @override
  Future<void> clearAll() => _localDataSource.clearAll();

  @override
  Future<void> deleteMeal(int id) => _localDataSource.delete(id);

  @override
  Future<List<MealEntity>> getAllMeals() => _localDataSource.getAll();

  @override
  Future<MealEntity?> getMealById(int id) => _localDataSource.getById(id);

  @override
  Future<TodayStats> getStats() async {
    final meals = await _localDataSource.getAll();
    final now = DateTime.now();
    final todayMeals = meals.where(
      (m) =>
          m.createdAt.year == now.year &&
          m.createdAt.month == now.month &&
          m.createdAt.day == now.day,
    );

    return TodayStats(
      totalMeals: meals.length,
      todayCalories: todayMeals.fold(0.0, (sum, m) => sum + m.calories),
      todayProtein: todayMeals.fold(0.0, (sum, m) => sum + m.protein),
    );
  }

  @override
  Future<MealEntity> saveMeal(MealEntity meal) => _localDataSource.save(meal);

  @override
  Stream<List<MealEntity>> watchMeals() => _localDataSource.watchAll();
}
