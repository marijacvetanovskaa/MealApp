import 'package:flutter/material.dart';
import 'package:meal_app/services/api_service.dart';
import '../models/meal.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;

  const MealDetailScreen({super.key, required this.mealId});

  @override
  _MealDetailScreenState createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final ApiService api = ApiService();
  Meal? finalMeal;

  @override
  void initState() {
    super.initState();
    loadMeal();
  }

  void loadMeal() async {
    final meal = await api.getMealDetail(widget.mealId);
    setState(() {
      finalMeal = meal;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Show loading indicator if meal is not loaded yet
    if (finalMeal == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(finalMeal!.strMeal)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(finalMeal!.strMealThumb),
            const SizedBox(height: 20),
            Text(
              "Instructions",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(finalMeal!.strInstructions ?? ""),
            const SizedBox(height: 20),
            Text(
              "Ingredients",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            ...finalMeal!.ingredients.map((i) => Text("- $i")),
            const SizedBox(height: 20),
            if (finalMeal!.strYoutube != null)
              ElevatedButton(
                onPressed: () {
                  // Add YouTube link opening logic here
                },
                child: const Text("Watch on YouTube"),
              ),
          ],
        ),
      ),
    );
  }
}
