import 'package:get/get.dart';

import '../core/widgets/main_shell.dart';
import '../core/widgets/main_shell_binding.dart';
import '../features/analysis/presentation/bindings/analysis_binding.dart';
import '../features/analysis/presentation/pages/analysis_page.dart';
import '../features/history/presentation/bindings/history_binding.dart';
import '../features/history/presentation/pages/meal_detail_page.dart';
import '../features/home/presentation/bindings/home_binding.dart';
import '../features/nutrition/presentation/bindings/nutrition_binding.dart';
import '../features/nutrition/presentation/pages/nutrition_result_page.dart';
import '../features/scanner/presentation/bindings/scanner_binding.dart';
import '../features/settings/presentation/bindings/settings_binding.dart';
import '../features/splash/presentation/bindings/splash_binding.dart';
import '../features/splash/presentation/pages/splash_page.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = AppRoutes.splash;

  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.main,
      page: () => const MainShell(),
      bindings: [
        MainShellBinding(),
        HomeBinding(),
        ScannerBinding(),
        HistoryBinding(),
        SettingsBinding(),
      ],
    ),
    GetPage(
      name: AppRoutes.analysis,
      page: () => const AnalysisPage(),
      binding: AnalysisBinding(),
    ),
    GetPage(
      name: AppRoutes.nutritionResult,
      page: () => const NutritionResultPage(),
      binding: NutritionBinding(),
    ),
    GetPage(
      name: AppRoutes.mealDetail,
      page: () => const MealDetailPage(),
      binding: HistoryBinding(),
    ),
  ];
}
