import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../core/services/dio_client.dart';
import '../core/services/gemini_vision_service.dart';
import '../core/services/local_storage_service.dart';
import '../core/services/nutrition_calculator_service.dart';
import '../core/theme/theme_controller.dart';
import '../features/analysis/domain/usecases/analyze_food_usecase.dart';
import '../features/history/data/datasources/meal_local_datasource.dart';
import '../features/history/data/repositories/meal_repository_impl.dart';
import '../features/history/domain/repositories/meal_repository.dart';
import '../features/history/domain/usecases/meal_usecases.dart';
import '../features/nutrition/data/repositories/nutrition_repository_impl.dart';
import '../features/nutrition/domain/repositories/nutrition_repository.dart';
import '../features/nutrition/domain/usecases/recalculate_nutrition_usecase.dart';
import '../features/scanner/data/repositories/gemini_repository_impl.dart';
import '../features/scanner/domain/repositories/gemini_repository.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(LocalStorageService(), permanent: true);
    Get.put(DioClient(), permanent: true);
    Get.put(NutritionCalculatorService(), permanent: true);
    Get.put(GeminiVisionService(Get.find()), permanent: true);
    Get.put(LocalNutritionDataSource(), permanent: true);

    Get.put<GeminiRepository>(
      GeminiRepositoryImpl(Get.find()),
      permanent: true,
    );
    Get.put<NutritionRepository>(
      NutritionRepositoryImpl(Get.find()),
      permanent: true,
    );
    Get.put(MealLocalDataSource(Get.find()), permanent: true);
    Get.put<MealRepository>(
      MealRepositoryImpl(Get.find()),
      permanent: true,
    );

    Get.put(AnalyzeFoodUseCase(Get.find(), Get.find(), Get.find()), permanent: true);
    Get.put(RecalculateNutritionUseCase(Get.find()), permanent: true);
    Get.put(SaveMealUseCase(Get.find()), permanent: true);
    Get.put(GetMealsUseCase(Get.find()), permanent: true);
    Get.put(DeleteMealUseCase(Get.find()), permanent: true);
    Get.put(GetTodayStatsUseCase(Get.find()), permanent: true);
    Get.put(ClearHistoryUseCase(Get.find()), permanent: true);

    Get.put(ThemeController(Get.find<GetStorage>()), permanent: true);
  }
}
