class RecipeDetail {
  final String idMeal;
  final String strMeal;
  final String strMealThumb;
  final String strInstructions;
  final String? strYoutube;
  final List<String> ingredients;

  RecipeDetail({
    required this.idMeal,
    required this.strMeal,
    required this.strMealThumb,
    required this.strInstructions,
    this.strYoutube,
    required this.ingredients,
  });

  factory RecipeDetail.fromJson(Map<String, dynamic> json) {
    List<String> ingredientsList = [];
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null && ingredient.isNotEmpty) {
        if (measure != null && measure.isNotEmpty) {
          ingredientsList.add('$ingredient (${measure.trim()})');
        } else {
          ingredientsList.add(ingredient);
        }
      }
    }

    return RecipeDetail(
      idMeal: json['idMeal'] as String? ?? '',
      strMeal: json['strMeal'] as String? ?? 'Unknown Meal',
      strMealThumb: json['strMealThumb'] as String? ?? '',
      strInstructions: json['strInstructions'] as String? ?? 'No instructions available.',
      strYoutube: json['strYoutube'] as String?,
      ingredients: ingredientsList,
    );
  }
}