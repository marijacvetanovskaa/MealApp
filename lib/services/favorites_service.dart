import '../models/meal.dart';


// Ova simulira baza za omileni
class FavoritesService {

  List<Meal> favorites = [];

  List<Meal> getFavorites() {
    return favorites;
  }

  void setFavorite(Meal meal) {
    favorites.add(meal);
  }
}
