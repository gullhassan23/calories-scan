import '../../features/nutrition/domain/entities/nutrition_profile.dart';

class NutritionCalculatorService {
  NutritionProfile scale(NutritionProfile per100g, double grams) {
    if (grams <= 0) {
      return NutritionProfile.empty();
    }

    final factor = grams / 100;
    return NutritionProfile(
      calories: _scale(per100g.calories, factor),
      protein: _scale(per100g.protein, factor),
      carbs: _scale(per100g.carbs, factor),
      fat: _scale(per100g.fat, factor),
      fiber: _scale(per100g.fiber, factor),
      sugar: _scale(per100g.sugar, factor),
      vitamins: per100g.vitamins.map(
        (key, value) => MapEntry(key, _scale(value, factor)),
      ),
      minerals: per100g.minerals.map(
        (key, value) => MapEntry(key, _scale(value, factor)),
      ),
    );
  }

  double _scale(double value, double factor) =>
      double.parse((value * factor).toStringAsFixed(2));
}
