import 'package:flutter/material.dart';
import 'package:meal_app/services/favorites_service.dart';
import '../models/meal.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavouriteMealsScreen extends StatefulWidget {

  final FavoritesService favoritesService;

  const FavouriteMealsScreen({super.key, required this.favoritesService});

  @override
  _FavouriteMealsScreenState createState() => _FavouriteMealsScreenState();
}

class _FavouriteMealsScreenState extends State<FavouriteMealsScreen> {
  List<Meal> meals = [];
  List<Meal> filtered = [];

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  void loadMeals() async {
    meals = widget.favoritesService.getFavorites();
    setState(() {
      filtered = meals;
    });
  }

  void openMealDetailsScreen(Meal meal) async {
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MealDetailScreen(mealId: meal.id,),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Favourites"),
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              itemCount: filtered.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, index) {
                final meal = filtered[index];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MealDetailScreen(mealId: meal.id),
                    ),
                  ),
                  child: MealCard(meal: meal, onTap: () => openMealDetailsScreen(meal), favoritesService: widget.favoritesService,),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
