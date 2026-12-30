//model za detalno prikazuvanje na recept
//gi cuva instrukciite, sostojkite i ostanatite podatoci

class Recipe {
  final String id;
  final String name;
  final String image;
  final String instructions;
  final String youtube;
  final List<String> ingredients;

  Recipe({
    required this.id,
    required this.name,
    required this.image,
    required this.instructions,
    required this.youtube,
    required this.ingredients,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    List<String> ingredients = [];

    for (int i = 1; i <= 20; i++) {
      String ingredient = json['strIngredient$i'] ?? '';
      String measure = json['strMeasure$i'] ?? '';

      if (ingredient.trim().isNotEmpty) {
        ingredients.add('$ingredient - $measure');
      }
    }

    return Recipe(
      id: (json['idMeal'] ?? '').toString(),
      name: (json['strMeal'] ?? '').toString(),
      image: (json['strMealThumb'] ?? '').toString(),
      instructions: (json['strInstructions'] ?? '').toString(),
      youtube: (json['strYoutube'] ?? '').toString(),
      ingredients: ingredients,
    );
  }
}