import '../entities/meal_entity.dart';
import '../repositories/meal_repository.dart';

class SaveMealUseCase {
  SaveMealUseCase(this._repository);

  final MealRepository _repository;

  Future<MealEntity> call(MealEntity meal) => _repository.saveMeal(meal);
}

class GetMealsUseCase {
  GetMealsUseCase(this._repository);

  final MealRepository _repository;

  Future<List<MealEntity>> call() => _repository.getAllMeals();
}

class DeleteMealUseCase {
  DeleteMealUseCase(this._repository);

  final MealRepository _repository;

  Future<void> call(int id) => _repository.deleteMeal(id);
}

class GetTodayStatsUseCase {
  GetTodayStatsUseCase(this._repository);

  final MealRepository _repository;

  Future<TodayStats> call() => _repository.getStats();
}

class ClearHistoryUseCase {
  ClearHistoryUseCase(this._repository);

  final MealRepository _repository;

  Future<void> call() => _repository.clearAll();
}
