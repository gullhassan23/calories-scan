import 'package:get/get.dart';

import '../../../history/domain/entities/meal_entity.dart';
import '../../../history/domain/usecases/meal_usecases.dart';

class HomeController extends GetxController {
  HomeController(this._getTodayStatsUseCase, this._getMealsUseCase);

  final GetTodayStatsUseCase _getTodayStatsUseCase;
  final GetMealsUseCase _getMealsUseCase;

  final RxBool isLoading = true.obs;
  final Rx<TodayStats?> stats = Rx<TodayStats?>(null);
  final RxList<MealEntity> recentMeals = <MealEntity>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    isLoading.value = true;
    try {
      stats.value = await _getTodayStatsUseCase();
      final meals = await _getMealsUseCase();
      recentMeals.assignAll(meals.take(5).toList());
    } finally {
      isLoading.value = false;
    }
  }
}
