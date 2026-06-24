import '../../../scanner/domain/entities/food_analysis_result.dart';
import '../../../nutrition/domain/entities/nutrition_profile.dart';

class AnalysisSession {
  const AnalysisSession({
    required this.imagePath,
    required this.imageBytes,
    required this.foodAnalysis,
    required this.per100gNutrition,
    required this.scaledNutrition,
    required this.weightGrams,
  });

  final String imagePath;
  final List<int> imageBytes;
  final FoodAnalysisResult foodAnalysis;
  final NutritionProfile per100gNutrition;
  final NutritionProfile scaledNutrition;
  final double weightGrams;
}
