import '../entities/meal_entity.dart';

abstract class MealRepository {
  Future<List<MealEntity>> getAllMeals();

  Future<MealEntity?> getMealById(int id);

  Future<MealEntity> saveMeal(MealEntity meal);

  Future<void> deleteMeal(int id);

  Future<void> clearAll();

  Future<TodayStats> getStats();

  Stream<List<MealEntity>> watchMeals();
}
