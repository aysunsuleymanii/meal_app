import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';
import '../models/recipe_detail.dart';

class MealDBService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final response = await http.get(Uri.parse('$_baseUrl/categories.php'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['categories'] != null) {
        return (data['categories'] as List)
            .map((json) => Category.fromJson(json))
            .toList();
      }
      return [];
    } else {
      throw Exception('Failed to load categories');
    }
  }

  Future<List<Meal>> fetchMealsByCategory(String categoryName) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/filter.php?c=$categoryName'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['meals'] != null) {
        return (data['meals'] as List)
            .map((json) => Meal.fromJson(json))
            .toList();
      }
      return [];
    } else {
      throw Exception('Failed to load meals for category $categoryName');
    }
  }

  Future<RecipeDetail> fetchRecipeDetails(String mealId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/lookup.php?i=$mealId'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['meals'] != null && (data['meals'] as List).isNotEmpty) {
        return RecipeDetail.fromJson(data['meals'][0]);
      }
      throw Exception('Recipe not found for ID $mealId');
    } else {
      throw Exception('Failed to load recipe details');
    }
  }

  Future<RecipeDetail> fetchRandomRecipe() async {
    final response = await http.get(Uri.parse('$_baseUrl/random.php'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['meals'] != null && (data['meals'] as List).isNotEmpty) {
        return RecipeDetail.fromJson(data['meals'][0]);
      }
      throw Exception('Failed to load random recipe');
    } else {
      throw Exception('Failed to load random recipe');
    }
  }
}
