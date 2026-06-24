import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/utils/date_utils.dart';
import '../../../../core/widgets/app_error_view.dart';
import '../../../../core/widgets/app_loading_view.dart';
import '../../../../core/widgets/nutrition_stat_card.dart';
import '../../../../core/widgets/responsive_scaffold.dart';
import '../../../../core/utils/responsive.dart';
import '../../domain/entities/meal_entity.dart';
import '../../domain/repositories/meal_repository.dart';

class MealDetailPage extends StatefulWidget {
  const MealDetailPage({super.key});

  @override
  State<MealDetailPage> createState() => _MealDetailPageState();
}

class _MealDetailPageState extends State<MealDetailPage> {
  final _repository = Get.find<MealRepository>();
  MealEntity? _meal;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadMeal();
  }

  Future<void> _loadMeal() async {
    final id = Get.arguments as int?;
    if (id == null) {
      setState(() {
        _error = 'Meal not found.';
        _isLoading = false;
      });
      return;
    }

    try {
      final meal = await _repository.getMealById(id);
      setState(() {
        _meal = meal;
        _error = meal == null ? 'Meal not found.' : null;
        _isLoading = false;
      });
    } catch (_) {
      setState(() {
        _error = 'Failed to load meal.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Meal Details',
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_isLoading) {
      return const AppLoadingView(message: 'Loading meal...');
    }
    if (_error != null) {
      return AppErrorView(message: _error!, onRetry: _loadMeal);
    }

    final meal = _meal!;
    return ListView(
      padding: Responsive.pagePadding(context),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.file(
            File(meal.imagePath),
            height: 220,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              height: 220,
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              child: const Icon(Icons.restaurant, size: 48),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(meal.foodName, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(
          '${meal.estimatedWeight.toStringAsFixed(0)}g • ${AppDateUtils.formatFull(meal.createdAt)}',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: Responsive.gridCrossAxisCount(context),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.4,
          children: [
            NutritionStatCard(
              label: 'Calories',
              value: meal.calories.toStringAsFixed(0),
              unit: 'kcal',
              icon: Icons.local_fire_department,
              color: Colors.orange,
            ),
            NutritionStatCard(
              label: 'Protein',
              value: meal.protein.toStringAsFixed(1),
              unit: 'g',
            ),
            NutritionStatCard(
              label: 'Carbs',
              value: meal.carbs.toStringAsFixed(1),
              unit: 'g',
            ),
            NutritionStatCard(
              label: 'Fat',
              value: meal.fat.toStringAsFixed(1),
              unit: 'g',
            ),
            NutritionStatCard(
              label: 'Fiber',
              value: meal.fiber.toStringAsFixed(1),
              unit: 'g',
            ),
            NutritionStatCard(
              label: 'Sugar',
              value: meal.sugar.toStringAsFixed(1),
              unit: 'g',
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text('Ingredients', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: meal.ingredients.map((i) => Chip(label: Text(i))).toList(),
        ),
        const SizedBox(height: 24),
        _section(context, 'Vitamins', meal.vitamins),
        const SizedBox(height: 16),
        _section(context, 'Minerals', meal.minerals),
      ],
    );
  }

  Widget _section(
    BuildContext context,
    String title,
    Map<String, double> data,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        if (data.isEmpty)
          const Text('No data available')
        else
          Card(
            child: Column(
              children: data.entries
                  .map(
                    (e) => ListTile(
                      dense: true,
                      title: Text(e.key),
                      trailing: Text('${e.value.toStringAsFixed(2)} mg'),
                    ),
                  )
                  .toList(),
            ),
          ),
      ],
    );
  }
}
