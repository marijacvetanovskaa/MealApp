import 'package:flutter/material.dart';
import 'package:meal_app/services/favorites_service.dart';
import '../models/meal.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap;
  final FavoritesService favoritesService;

  MealCard({required this.meal, required this.onTap, required this.favoritesService});

  void setFavorite() {
    favoritesService.setFavorite(meal);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Column(
          children: [
            Image.network(meal.strMealThumb, height: 100, fit: BoxFit.cover),
            SizedBox(height: 8),
            Text(meal.strMeal, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            IconButton(
            icon: const Icon(Icons.shuffle),
            onPressed: setFavorite,
          ),
          ],
        ),
      ),
    );
  }
}
