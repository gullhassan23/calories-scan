import '../entities/food_analysis_result.dart';

abstract class GeminiRepository {
  Future<FoodAnalysisResult> analyzeFood(List<int> imageBytes);
}
