import '../entities/nutrition_profile.dart';

abstract class NutritionRepository {
  Future<NutritionProfile> lookupPer100g({
    required String foodName,
    List<String> ingredients = const [],
  });
}
