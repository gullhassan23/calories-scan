import '../../../../core/services/nutrition_calculator_service.dart';
import '../../../../core/utils/image_helper.dart';
import '../entities/analysis_session.dart';
import '../../../nutrition/domain/repositories/nutrition_repository.dart';
import '../../../scanner/domain/repositories/gemini_repository.dart';

class AnalyzeFoodUseCase {
  AnalyzeFoodUseCase(
    this._geminiRepository,
    this._nutritionRepository,
    this._calculator,
  );

  final GeminiRepository _geminiRepository;
  final NutritionRepository _nutritionRepository;
  final NutritionCalculatorService _calculator;

  Future<AnalysisSession> call(String imagePath) async {
    final imageBytes = await ImageHelper.compressForUpload(imagePath);
    final analysis = await _geminiRepository.analyzeFood(imageBytes);
    final per100g = await _nutritionRepository.lookupPer100g(
      foodName: analysis.foodName,
      ingredients: analysis.ingredients,
    );
    final scaled = _calculator.scale(per100g, analysis.weightGrams);

    return AnalysisSession(
      imagePath: imagePath,
      imageBytes: imageBytes,
      foodAnalysis: analysis,
      per100gNutrition: per100g,
      scaledNutrition: scaled,
      weightGrams: analysis.weightGrams,
    );
  }
}
