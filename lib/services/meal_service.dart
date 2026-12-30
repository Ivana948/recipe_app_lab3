//service za povikuvanje na themealdb api
//gi prezema kategorii, jadenja i recepti od api

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';
import '../models/recipe.dart';

class MealService {
  final String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  //gi prezema site kategorii
  Future<List<Category>> fetchCategories() async {
    final response = await http.get(
      Uri.parse('$baseUrl/categories.php'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['categories'] as List)
          .map((json) => Category.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  //gi prezema jadenjata od izbranata kategorija
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final response = await http.get(
      Uri.parse('$baseUrl/filter.php?c=${Uri.encodeComponent(category)}'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['meals'] as List)
          .map((json) => Meal.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load meals');
    }
  }

  //prebaruva jadenja spored vneseniot tekst
  Future<List<Meal>> searchMeals(String query) async {
    final response = await http.get(
      Uri.parse('$baseUrl/search.php?s=${Uri.encodeComponent(query)}'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['meals'] == null) {
        return [];
      }

      return (data['meals'] as List)
          .map((json) => Meal.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to search meals');
    }
  }

  //gi prezema detalite za eden recept
  Future<Recipe> fetchRecipe(String id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/lookup.php?i=$id'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['meals'] == null || (data['meals'] as List).isEmpty) {
        throw Exception('Recipe not found');
      }

      return Recipe.fromJson(data['meals'][0]);
    } else {
      throw Exception('Failed to load recipe');
    }
  }

  //prezema eden slucaen recept
  Future<Recipe> fetchRandomRecipe() async {
    final response = await http.get(
      Uri.parse('$baseUrl/random.php'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return Recipe.fromJson(data['meals'][0]);
    } else {
      throw Exception('Failed to load random recipe');
    }
  }
}