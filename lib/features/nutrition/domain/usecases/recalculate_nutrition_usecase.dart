import '../../../../core/services/nutrition_calculator_service.dart';
import '../entities/nutrition_profile.dart';

class RecalculateNutritionUseCase {
  RecalculateNutritionUseCase(this._calculator);

  final NutritionCalculatorService _calculator;

  NutritionProfile call(NutritionProfile per100g, double grams) {
    return _calculator.scale(per100g, grams);
  }
}
