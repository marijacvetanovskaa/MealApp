import 'package:flutter/material.dart';
import 'package:meal_app/services/favorites_service.dart';
import '../services/api_service.dart';
import '../models/meal.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class CategoryMealsScreen extends StatefulWidget {
  final String category;
  final FavoritesService favoritesService;
  const CategoryMealsScreen({super.key, required this.category, required this.favoritesService});

  @override
  _CategoryMealsScreenState createState() => _CategoryMealsScreenState();
}

class _CategoryMealsScreenState extends State<CategoryMealsScreen> {
  final ApiService api = ApiService();
  List<Meal> meals = [];
  List<Meal> filtered = [];

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  void loadMeals() async {
    meals = await api.getMealsByCategory(widget.category);
    setState(() {
      filtered = meals;
    });
  }

  void searchMeals(String query) async {
    if (query.isEmpty) {
      setState(() => filtered = meals);
      return;
    }
    filtered = await api.searchMeals(query);
    setState(() {});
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
        title: Text(widget.category),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              onChanged: searchMeals,
              decoration: const InputDecoration(
                hintText: "Search meals...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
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
