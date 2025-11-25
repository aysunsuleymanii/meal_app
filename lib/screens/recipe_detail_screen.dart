import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/recipe_detail.dart';
import '../services/meal_db_service.dart';

class RecipeDetailScreen extends StatefulWidget {
  final String mealId;

  const RecipeDetailScreen({super.key, required this.mealId});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  final MealDBService _service = MealDBService();
  RecipeDetail? _recipe;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  void _fetchData() async {
    try {
      final recipe = await _service.fetchRecipeDetails(widget.mealId);
      setState(() {
        _recipe = recipe;
        _isLoading = false;
      });
    } catch (e) {
      print('Error fetching recipe details: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _launchYouTube() async {
    if (_recipe?.strYoutube != null) {
      final Uri url = Uri.parse(_recipe!.strYoutube!);
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open YouTube link.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (_recipe == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Recipe details not found.')),
      );
    }

    final recipe = _recipe!;

    return Scaffold(
      appBar: AppBar(title: Text(recipe.strMeal)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                recipe.strMealThumb,
                fit: BoxFit.cover,
                height: 250,
                width: double.infinity,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              recipe.strMeal,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const Divider(height: 30),

            const Text(
              'Instructions',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(recipe.strInstructions),
            const SizedBox(height: 20),

            const Text(
              'Ingredients',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ...recipe.ingredients
                .map(
                  (i) => Padding(
                    padding: const EdgeInsets.only(bottom: 4.0),
                    child: Text('• $i', style: const TextStyle(fontSize: 16)),
                  ),
                )
                .toList(),
            const SizedBox(height: 20),

            if (recipe.strYoutube != null && recipe.strYoutube!.isNotEmpty)
              ElevatedButton.icon(
                onPressed: _launchYouTube,
                icon: const Icon(Icons.play_circle_fill),
                label: const Text('Watch on YouTube'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 45),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
