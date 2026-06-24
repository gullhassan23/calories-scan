import 'package:get/get.dart';

import '../../domain/entities/meal_entity.dart';
import '../../domain/usecases/meal_usecases.dart';

class HistoryController extends GetxController {
  HistoryController(this._getMealsUseCase, this._deleteMealUseCase);

  final GetMealsUseCase _getMealsUseCase;
  final DeleteMealUseCase _deleteMealUseCase;

  final RxBool isLoading = true.obs;
  final RxList<MealEntity> meals = <MealEntity>[].obs;
  final RxString searchQuery = ''.obs;

  List<MealEntity> get filteredMeals {
    final query = searchQuery.value.trim().toLowerCase();
    if (query.isEmpty) return meals;
    return meals.where((meal) {
      final inName = meal.foodName.toLowerCase().contains(query);
      final inIngredients = meal.ingredients
          .any((i) => i.toLowerCase().contains(query));
      return inName || inIngredients;
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    loadMeals();
  }

  Future<void> loadMeals() async {
    isLoading.value = true;
    try {
      final result = await _getMealsUseCase();
      meals.assignAll(result);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteMeal(int id) async {
    await _deleteMealUseCase(id);
    meals.removeWhere((m) => m.id == id);
    Get.snackbar('Deleted', 'Meal removed from history.');
  }

  void updateSearch(String query) => searchQuery.value = query;
}
