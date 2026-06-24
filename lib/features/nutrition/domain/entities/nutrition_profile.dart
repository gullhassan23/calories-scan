class NutritionProfile {
  const NutritionProfile({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.fiber,
    required this.sugar,
    this.vitamins = const {},
    this.minerals = const {},
  });

  factory NutritionProfile.empty() => const NutritionProfile(
        calories: 0,
        protein: 0,
        carbs: 0,
        fat: 0,
        fiber: 0,
        sugar: 0,
      );

  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final double fiber;
  final double sugar;
  final Map<String, double> vitamins;
  final Map<String, double> minerals;

  bool get hasData => calories > 0 || protein > 0 || carbs > 0 || fat > 0;
}
