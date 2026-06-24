import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/app_empty_view.dart';
import '../../../../core/widgets/app_loading_view.dart';
import '../../../../core/widgets/main_shell.dart';
import '../../../../core/widgets/meal_card.dart';
import '../../../../core/widgets/nutrition_stat_card.dart';
import '../../../../core/widgets/responsive_scaffold.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../routes/app_routes.dart';
import '../controllers/home_controller.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Home',
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.find<MainShellController>().goToScan(),
        icon: const Icon(Icons.camera_alt),
        label: const Text('Scan Food'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const AppLoadingView(message: 'Loading dashboard...');
        }

        final stats = controller.stats.value;
        return RefreshIndicator(
          onRefresh: controller.loadData,
          child: ListView(
            padding: Responsive.pagePadding(context),
            children: [
              Text(
                'Today\'s Overview',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = Responsive.gridCrossAxisCount(context);
                  return GridView.count(
                    crossAxisCount: crossAxisCount,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.4,
                    children: [
                      NutritionStatCard(
                        label: 'Total Scans',
                        value: '${stats?.totalMeals ?? 0}',
                        unit: 'meals',
                        icon: Icons.restaurant,
                      ),
                      NutritionStatCard(
                        label: 'Today Calories',
                        value: (stats?.todayCalories ?? 0).toStringAsFixed(0),
                        unit: 'kcal',
                        icon: Icons.local_fire_department,
                        color: Colors.orange,
                      ),
                      NutritionStatCard(
                        label: 'Today Protein',
                        value: (stats?.todayProtein ?? 0).toStringAsFixed(0),
                        unit: 'g',
                        icon: Icons.fitness_center,
                        color: Colors.blue,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),
              Text(
                'Recent Scans',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              if (controller.recentMeals.isEmpty)
                const AppEmptyView(
                  title: 'No scans yet',
                  subtitle: 'Scan your first meal to see it here.',
                  icon: Icons.camera_alt_outlined,
                )
              else
                ...controller.recentMeals.map(
                  (meal) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: MealCard(
                      meal: meal,
                      onTap: () => Get.toNamed(
                        AppRoutes.mealDetail,
                        arguments: meal.id,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}
