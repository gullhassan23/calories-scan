import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/app_empty_view.dart';
import '../../../../core/widgets/app_loading_view.dart';
import '../../../../core/widgets/meal_card.dart';
import '../../../../core/widgets/responsive_scaffold.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../routes/app_routes.dart';
import '../controllers/history_controller.dart';

class HistoryPage extends GetView<HistoryController> {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'History',
      body: Column(
        children: [
          Padding(
            padding: Responsive.pagePadding(context).copyWith(bottom: 0),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search meals...',
              ),
              onChanged: controller.updateSearch,
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const AppLoadingView(message: 'Loading history...');
              }

              final items = controller.filteredMeals;
              if (items.isEmpty) {
                return AppEmptyView(
                  title: controller.searchQuery.value.isEmpty
                      ? 'No saved meals'
                      : 'No results found',
                  subtitle: controller.searchQuery.value.isEmpty
                      ? 'Saved scans will appear here.'
                      : 'Try a different search term.',
                  icon: Icons.history,
                );
              }

              return RefreshIndicator(
                onRefresh: controller.loadMeals,
                child: ListView.separated(
                  padding: Responsive.pagePadding(context),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final meal = items[index];
                    return MealCard(
                      meal: meal,
                      onTap: () => Get.toNamed(
                        AppRoutes.mealDetail,
                        arguments: meal.id,
                      ),
                      onDelete: () => _confirmDelete(context, meal.id),
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete meal?'),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await controller.deleteMeal(id);
    }
  }
}
