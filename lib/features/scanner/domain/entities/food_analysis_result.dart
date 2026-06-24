class FoodAnalysisResult {
  const FoodAnalysisResult({
    required this.foodName,
    required this.ingredients,
    required this.servingSize,
    required this.weightGrams,
  });

  final String foodName;
  final List<String> ingredients;
  final String servingSize;
  final double weightGrams;
}
