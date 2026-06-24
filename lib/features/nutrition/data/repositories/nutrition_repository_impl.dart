import 'dart:convert';

import 'package:flutter/services.dart';

import '../../../../core/constants/asset_paths.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/string_matcher.dart';
import '../../domain/entities/nutrition_profile.dart';
import '../../domain/repositories/nutrition_repository.dart';

class NutritionFoodEntry {
  NutritionFoodEntry({
    required this.name,
    required this.aliases,
    required this.profile,
  });

  factory NutritionFoodEntry.fromJson(Map<String, dynamic> json) {
    return NutritionFoodEntry(
      name: json['name'] as String,
      aliases: (json['aliases'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      profile: NutritionProfile(
        calories: (json['calories'] as num).toDouble(),
        protein: (json['protein'] as num).toDouble(),
        carbs: (json['carbs'] as num).toDouble(),
        fat: (json['fat'] as num).toDouble(),
        fiber: (json['fiber'] as num?)?.toDouble() ?? 0,
        sugar: (json['sugar'] as num?)?.toDouble() ?? 0,
        vitamins: _parseNutrients(json['vitamins']),
        minerals: _parseNutrients(json['minerals']),
      ),
    );
  }

  final String name;
  final List<String> aliases;
  final NutritionProfile profile;

  static Map<String, double> _parseNutrients(dynamic data) {
    if (data is! Map) return {};
    return data.map(
      (key, value) => MapEntry(key.toString(), (value as num).toDouble()),
    );
  }
}

class LocalNutritionDataSource {
  List<NutritionFoodEntry>? _cache;

  Future<List<NutritionFoodEntry>> loadFoods() async {
    if (_cache != null) return _cache!;
    final jsonString = await rootBundle.loadString(AssetPaths.nutritionFoods);
    final list = jsonDecode(jsonString) as List<dynamic>;
    _cache = list
        .map((e) => NutritionFoodEntry.fromJson(e as Map<String, dynamic>))
        .toList();
    return _cache!;
  }
}

class NutritionRepositoryImpl implements NutritionRepository {
  NutritionRepositoryImpl(this._dataSource);

  final LocalNutritionDataSource _dataSource;

  @override
  Future<NutritionProfile> lookupPer100g({
    required String foodName,
    List<String> ingredients = const [],
  }) async {
    final foods = await _dataSource.loadFoods();
    final queries = [foodName, ...ingredients];

    NutritionFoodEntry? bestMatch;
    var bestScore = 0.0;

    for (final food in foods) {
      for (final query in queries) {
        final nameScore = StringMatcher.similarity(query, food.name);
        final aliasScores = food.aliases
            .map((alias) => StringMatcher.similarity(query, alias))
            .fold(0.0, (a, b) => a > b ? a : b);
        final score = nameScore > aliasScores ? nameScore : aliasScores;
        if (score > bestScore) {
          bestScore = score;
          bestMatch = food;
        }
      }
    }

    if (bestMatch == null || bestScore < 0.35) {
      throw FoodNotFoundException(foodName);
    }

    return bestMatch.profile;
  }
}
