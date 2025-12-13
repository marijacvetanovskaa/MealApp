import 'package:flutter/material.dart';
import 'package:meal_app/screens/favourite_meals_screen.dart';
import 'package:meal_app/services/favorites_service.dart';
import '../services/api_service.dart';
import '../widgets/category_card.dart';
import '../models/category.dart';
import 'category_meals_screen.dart';
import 'meal_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService api = ApiService();
  final FavoritesService favoritesService = FavoritesService();
  List<Category> categories = [];
  List<Category> filtered = [];

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  void loadCategories() async {
    categories = await api.getCategories();
    setState(() {
      filtered = categories;
    });
  }

  void searchCategory(String query) {
    setState(() {
      filtered = categories
          .where((c) =>
              c.strCategory.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void openRandomMeal() async {
    final meal = await api.getRandomMeal();
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MealDetailScreen(mealId: meal.id),
      ),
    );
  }

  void openCategoryScreen(String category) async {
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryMealsScreen(category: category, favoritesService: favoritesService,),
      ),
    );
  }

  void openFavourites() async {
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FavouriteMealsScreen(favoritesService: favoritesService,),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Meal Categories"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shuffle),
            onPressed: openRandomMeal,
          ),
          IconButton(
            icon: const Icon(Icons.shuffle),
            onPressed: openFavourites,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              onChanged: searchCategory,
              decoration: const InputDecoration(
                hintText: "Search categories...",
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
                final category = filtered[index];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CategoryMealsScreen(
                        category: category.strCategory,
                        favoritesService: favoritesService,
                      ),
                    ),
                  ),
                  child: CategoryCard(category: category, onTap: () => openCategoryScreen(category.strCategory),),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
