class MealEntity {
  const MealEntity({
    required this.id,
    required this.imagePath,
    required this.foodName,
    required this.ingredients,
    required this.estimatedWeight,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.fiber,
    required this.sugar,
    required this.vitamins,
    required this.minerals,
    required this.createdAt,
  });

  final int id;
  final String imagePath;
  final String foodName;
  final List<String> ingredients;
  final double estimatedWeight;
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final double fiber;
  final double sugar;
  final Map<String, double> vitamins;
  final Map<String, double> minerals;
  final DateTime createdAt;
}

class TodayStats {
  const TodayStats({
    required this.totalMeals,
    required this.todayCalories,
    required this.todayProtein,
  });

  final int totalMeals;
  final double todayCalories;
  final double todayProtein;
}
