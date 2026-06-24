import 'package:get/get.dart';

import '../../../history/domain/usecases/meal_usecases.dart';
import '../../../history/presentation/controllers/history_controller.dart';
import '../../../home/presentation/controllers/home_controller.dart';
import '../../../../core/theme/theme_controller.dart';

class SettingsController extends GetxController {
  SettingsController(this._clearHistoryUseCase, this._themeController);

  final ClearHistoryUseCase _clearHistoryUseCase;
  final ThemeController _themeController;

  void setLightMode() => _themeController.setLightMode();

  void setDarkMode() => _themeController.setDarkMode();

  Future<void> clearHistory() async {
    await _clearHistoryUseCase();
    if (Get.isRegistered<HistoryController>()) {
      await Get.find<HistoryController>().loadMeals();
    }
    if (Get.isRegistered<HomeController>()) {
      await Get.find<HomeController>().loadData();
    }
    Get.snackbar('Cleared', 'Meal history has been cleared.');
  }
}
