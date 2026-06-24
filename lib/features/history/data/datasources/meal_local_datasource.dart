import 'package:hive/hive.dart';

import '../../../../core/services/local_storage_service.dart';
import '../../domain/entities/meal_entity.dart';
import '../models/meal_model.dart';
import '../models/meal_model_mapper.dart';

class MealLocalDataSource {
  MealLocalDataSource(this._localStorageService);

  final LocalStorageService _localStorageService;

  Box<MealModel> get _mealBox => _localStorageService.mealBox;

  Future<List<MealEntity>> getAll() async {
    try {
      final meals = _mealBox.values.toList();
      meals.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return meals.map((model) => model.toEntity()).toList();
    } catch (error) {
      throw Exception('Failed to load meals from storage: $error');
    }
  }

  Future<MealEntity?> getById(int id) async {
    try {
      final meal = _mealBox.get(id);
      return meal?.toEntity();
    } catch (error) {
      throw Exception('Failed to load meal $id from storage: $error');
    }
  }

  Future<MealEntity> save(MealEntity entity) async {
    try {
      if (entity.id == 0) {
        final model = MealModelMapper.fromEntity(entity);
        final newKey = await _mealBox.add(model);
        final persisted = model.copyWith(id: newKey as int);
        await _mealBox.put(newKey, persisted);
        return persisted.toEntity();
      }

      final model = MealModelMapper.fromEntity(entity);
      await _mealBox.put(entity.id, model);
      return model.toEntity();
    } catch (error) {
      throw Exception('Failed to save meal: $error');
    }
  }

  Future<void> delete(int id) async {
    try {
      await _mealBox.delete(id);
    } catch (error) {
      throw Exception('Failed to delete meal $id: $error');
    }
  }

  Future<void> clearAll() async {
    try {
      await _mealBox.clear();
    } catch (error) {
      throw Exception('Failed to clear meal history: $error');
    }
  }

  Stream<List<MealEntity>> watchAll() async* {
    yield await getAll();
    await for (final _ in _mealBox.watch()) {
      yield await getAll();
    }
  }
}
