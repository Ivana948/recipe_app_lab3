//service za upravuvanje so omileni recepti
//gi zacuvuva i prezema omilenite recepti lokalno

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesService {
  static const String _favoritesKey = 'favorite_meals';

  //gi prezema site zacuvani omileni recepti
  static Future<List<Meal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_favoritesKey) ?? [];

    return favorites.map((item) {
      return Meal.fromJson(jsonDecode(item));
    }).toList();
  }

  //proveruva dali receptot e oznacen kako omilen
  static Future<bool> isFavorite(String mealId) async {
    final favorites = await getFavorites();

    return favorites.any((meal) => meal.id == mealId);
  }

  //dodava ili otstranuva recept od omileni
  static Future<void> toggleFavorite(Meal meal) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_favoritesKey) ?? [];

    final index = favorites.indexWhere((item) {
      final data = jsonDecode(item);
      return data['idMeal'] == meal.id;
    });

    if (index >= 0) {
      favorites.removeAt(index);
    } else {
      favorites.add(jsonEncode({
        'idMeal': meal.id,
        'strMeal': meal.name,
        'strMealThumb': meal.image,
      }));
    }

    await prefs.setStringList(_favoritesKey, favorites);
  }
}
