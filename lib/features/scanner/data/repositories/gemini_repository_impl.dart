import '../../../../core/services/gemini_vision_service.dart';
import '../../domain/entities/food_analysis_result.dart';
import '../../domain/repositories/gemini_repository.dart';

class GeminiRepositoryImpl implements GeminiRepository {
  GeminiRepositoryImpl(this._service);

  final GeminiVisionService _service;

  @override
  Future<FoodAnalysisResult> analyzeFood(List<int> imageBytes) {
    return _service.analyzeImage(imageBytes);
  }
}
