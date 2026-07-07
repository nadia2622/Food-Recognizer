class Meal {
  final String idMeal;
  final String strMeal;
  final String? strInstructions;
  final String? strMealThumb;
  final Map<String, String> ingredients; // K -> V (Ingredient -> Measure)

  Meal({
    required this.idMeal,
    required this.strMeal,
    this.strInstructions,
    this.strMealThumb,
    required this.ingredients,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    Map<String, String> parsedIngredients = {};
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];
      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        parsedIngredients[ingredient.toString()] = (measure ?? "").toString();
      }
    }

    return Meal(
      idMeal: json['idMeal'] ?? '',
      strMeal: json['strMeal'] ?? 'Unknown Meal',
      strInstructions: json['strInstructions'],
      strMealThumb: json['strMealThumb'],
      ingredients: parsedIngredients,
    );
  }
}
