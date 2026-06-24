import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/main_shell.dart';
import '../../../../core/widgets/nutrition_stat_card.dart';
import '../../../../core/widgets/portion_editor_sheet.dart';
import '../../../../core/widgets/responsive_scaffold.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../routes/app_routes.dart';
import '../controllers/nutrition_controller.dart';

class NutritionResultPage extends GetView<NutritionController> {
  const NutritionResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final analysis = controller.session.foodAnalysis;

    return ResponsiveScaffold(
      title: 'Nutrition Result',
      body: ListView(
        padding: Responsive.pagePadding(context),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.file(
              File(controller.session.imagePath),
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            analysis.foodName,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 4),
          Obx(
            () => Text(
              '${controller.weightGrams.value.toStringAsFixed(0)}g • ${analysis.servingSize}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
          const SizedBox(height: 16),
          Obx(() {
            final nutrition = controller.scaledNutrition.value;
            return GridView.count(
              crossAxisCount: Responsive.gridCrossAxisCount(context),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: [
                NutritionStatCard(
                  label: 'Calories',
                  value: nutrition.calories.toStringAsFixed(0),
                  unit: 'kcal',
                  icon: Icons.local_fire_department,
                  color: Colors.orange,
                ),
                NutritionStatCard(
                  label: 'Protein',
                  value: nutrition.protein.toStringAsFixed(1),
                  unit: 'g',
                  icon: Icons.fitness_center,
                ),
                NutritionStatCard(
                  label: 'Carbs',
                  value: nutrition.carbs.toStringAsFixed(1),
                  unit: 'g',
                  icon: Icons.grain,
                ),
                NutritionStatCard(
                  label: 'Fat',
                  value: nutrition.fat.toStringAsFixed(1),
                  unit: 'g',
                  icon: Icons.water_drop,
                ),
                NutritionStatCard(
                  label: 'Fiber',
                  value: nutrition.fiber.toStringAsFixed(1),
                  unit: 'g',
                ),
                NutritionStatCard(
                  label: 'Sugar',
                  value: nutrition.sugar.toStringAsFixed(1),
                  unit: 'g',
                ),
              ],
            );
          }),
          const SizedBox(height: 24),
          Text('Ingredients', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (analysis.ingredients.isEmpty)
            Text(
              'No ingredients identified',
              style: Theme.of(context).textTheme.bodyMedium,
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: analysis.ingredients
                  .map((item) => Chip(label: Text(item)))
                  .toList(),
            ),
          const SizedBox(height: 24),
          Obx(() => _NutrientSection(
                title: 'Vitamins',
                nutrients: controller.scaledNutrition.value.vitamins,
              )),
          const SizedBox(height: 16),
          Obx(() => _NutrientSection(
                title: 'Minerals',
                nutrients: controller.scaledNutrition.value.minerals,
              )),
          const SizedBox(height: 24),
          Obx(
            () => FilledButton.icon(
              onPressed: controller.isSaving.value ? null : _saveMeal,
              icon: controller.isSaving.value
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save),
              label: const Text('Save Meal'),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _showPortionEditor,
            icon: const Icon(Icons.scale),
            label: const Text('Edit Portion'),
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: () {
              Get.until((route) => route.settings.name == AppRoutes.main);
              Get.find<MainShellController>().goToScan();
            },
            icon: const Icon(Icons.camera_alt_outlined),
            label: const Text('Scan Again'),
          ),
        ],
      ),
    );
  }

  Future<void> _saveMeal() async {
    final saved = await controller.saveMeal();
    if (saved) {
      Get.until((route) => route.settings.name == AppRoutes.main);
    }
  }

  void _showPortionEditor() {
    showModalBottomSheet<void>(
      context: Get.context!,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => Obx(
        () => PortionEditorSheet(
          currentGrams: controller.weightGrams.value,
          onChanged: controller.updateWeight,
        ),
      ),
    );
  }
}

class _NutrientSection extends StatelessWidget {
  const _NutrientSection({
    required this.title,
    required this.nutrients,
  });

  final String title;
  final Map<String, double> nutrients;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        if (nutrients.isEmpty)
          Text(
            'No data available',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          )
        else
          Card(
            child: Column(
              children: nutrients.entries.map((entry) {
                return ListTile(
                  dense: true,
                  title: Text(entry.key),
                  trailing: Text('${entry.value.toStringAsFixed(2)} mg'),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}
