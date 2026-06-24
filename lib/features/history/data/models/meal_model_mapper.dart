import '../../domain/entities/meal_entity.dart';
import '../models/meal_model.dart';

extension MealModelMapper on MealModel {
  MealEntity toEntity() {
    return MealEntity(
      id: id,
      imagePath: imagePath,
      foodName: foodName,
      ingredients: List<String>.from(ingredients),
      estimatedWeight: estimatedWeight,
      calories: calories,
      protein: protein,
      carbs: carbs,
      fat: fat,
      fiber: fiber,
      sugar: sugar,
      vitamins: Map<String, double>.from(vitamins),
      minerals: Map<String, double>.from(minerals),
      createdAt: createdAt,
    );
  }

  static MealModel fromEntity(MealEntity entity) {
    return MealModel(
      id: entity.id,
      imagePath: entity.imagePath,
      foodName: entity.foodName,
      ingredients: List<String>.from(entity.ingredients),
      estimatedWeight: entity.estimatedWeight,
      calories: entity.calories,
      protein: entity.protein,
      carbs: entity.carbs,
      fat: entity.fat,
      fiber: entity.fiber,
      sugar: entity.sugar,
      vitamins: Map<String, double>.from(entity.vitamins),
      minerals: Map<String, double>.from(entity.minerals),
      createdAt: entity.createdAt,
    );
  }
}
