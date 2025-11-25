class Meal {
  final String id;
  final String strMeal;
  final String strMealThumb;
  final String? strInstructions;
  final String? strYoutube;
  final List<String> ingredients;

  Meal({
    required this.id,
    required this.strMeal,
    required this.strMealThumb,
    this.strInstructions,
    this.strYoutube,
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    // Генерира листа со состојки
    List<String> ingredients = [];
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];
      if (ingredient != null && ingredient.toString().isNotEmpty) {
        ingredients.add("$ingredient - ${measure ?? ''}".trim());
      }
    }

    return Meal(
      id: json['idMeal'],
      strMeal: json['strMeal'],
      strMealThumb: json['strMealThumb'],
      strInstructions: json['strInstructions'],
      strYoutube: json['strYoutube'],
      ingredients: ingredients,
    );
  }
}
