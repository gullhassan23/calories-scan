import 'package:get/get.dart';

import '../../../../core/utils/image_helper.dart';
import '../../../analysis/domain/entities/analysis_session.dart';
import '../../../history/domain/entities/meal_entity.dart';
import '../../../history/domain/usecases/meal_usecases.dart';
import '../../../history/presentation/controllers/history_controller.dart';
import '../../../home/presentation/controllers/home_controller.dart';
import '../../domain/entities/nutrition_profile.dart';
import '../../domain/usecases/recalculate_nutrition_usecase.dart';

class NutritionController extends GetxController {
  NutritionController(
    this._recalculateUseCase,
    this._saveMealUseCase,
  );

  final RecalculateNutritionUseCase _recalculateUseCase;
  final SaveMealUseCase _saveMealUseCase;

  late AnalysisSession session;
  late NutritionProfile per100g;
  final RxDouble weightGrams = 100.0.obs;
  final Rx<NutritionProfile> scaledNutrition = NutritionProfile.empty().obs;
  final RxBool isSaving = false.obs;

  @override
  void onInit() {
    super.onInit();
    session = Get.arguments as AnalysisSession;
    per100g = session.per100gNutrition;
    weightGrams.value = session.weightGrams;
    _recalculate();
  }

  void updateWeight(double grams) {
    weightGrams.value = grams;
    _recalculate();
  }

  void _recalculate() {
    scaledNutrition.value =
        _recalculateUseCase(per100g, weightGrams.value);
  }

  Future<bool> saveMeal() async {
    isSaving.value = true;
    try {
      final persistedPath =
          await ImageHelper.persistMealImage(session.imagePath);
      final nutrition = scaledNutrition.value;

      await _saveMealUseCase(
        MealEntity(
          id: 0,
          imagePath: persistedPath,
          foodName: session.foodAnalysis.foodName,
          ingredients: session.foodAnalysis.ingredients,
          estimatedWeight: weightGrams.value,
          calories: nutrition.calories,
          protein: nutrition.protein,
          carbs: nutrition.carbs,
          fat: nutrition.fat,
          fiber: nutrition.fiber,
          sugar: nutrition.sugar,
          vitamins: nutrition.vitamins,
          minerals: nutrition.minerals,
          createdAt: DateTime.now(),
        ),
      );

      if (Get.isRegistered<HomeController>()) {
        await Get.find<HomeController>().loadData();
      }
      if (Get.isRegistered<HistoryController>()) {
        await Get.find<HistoryController>().loadMeals();
      }

      Get.snackbar('Saved', 'Meal saved to history.');
      return true;
    } finally {
      isSaving.value = false;
    }
  }
}
