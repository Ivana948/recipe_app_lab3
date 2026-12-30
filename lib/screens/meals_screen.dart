//ekran so jadenja od izbranata kategorija
//ovozmozuva prebaruvanje i dodavanje recepti vo omileni

import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../services/favorites_service.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({
    super.key,
    required this.category,
  });

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final MealService mealService = MealService();

  List<Meal> meals = [];
  bool isLoading = true;
  Set<String> favoriteIds = {};

  @override
  void initState() {
    super.initState();
    loadMeals();
    loadFavorites();
  }

  //gi prezema jadenjata od izbranata kategorija
  Future<void> loadMeals() async {
    setState(() {
      isLoading = true;
    });

    try {
      final result =
      await mealService.fetchMealsByCategory(widget.category);

      if (!mounted) return;

      setState(() {
        meals = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  //gi prezema zacuvanite omileni recepti
  Future<void> loadFavorites() async {
    final favorites = await FavoritesService.getFavorites();

    if (!mounted) return;

    setState(() {
      favoriteIds = favorites.map((meal) => meal.id).toSet();
    });
  }

  //prebaruva jadenja spored nivnoto ime
  Future<void> searchMeals(String query) async {
    if (query.trim().isEmpty) {
      loadMeals();
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final result = await mealService.searchMeals(query);

      if (!mounted) return;

      setState(() {
        meals = result.where((meal) {
          return meal.name.toLowerCase().contains(
            query.toLowerCase(),
          );
        }).toList();
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  //dodava ili otstranuva recept od omileni
  Future<void> toggleFavorite(Meal meal) async {
    await FavoritesService.toggleFavorite(meal);

    if (!mounted) return;

    setState(() {
      if (favoriteIds.contains(meal.id)) {
        favoriteIds.remove(meal.id);
      } else {
        favoriteIds.add(meal.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.category,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF351C3B),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 4),
            child: SizedBox(
              width: double.infinity,
              child: Text(
                '${widget.category} recipes',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF351C3B),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              child: Text(
                'Discover something delicious today.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF927B95),
                  fontSize: 14,
                ),
              ),
            ),
          ),

          //pole za prebaruvanje na jadenja
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search meals...',
                prefixIcon: Icon(
                  Icons.search,
                  color: Color(0xFF873F91),
                ),
              ),
              onChanged: searchMeals,
            ),
          ),

          //prikaz na jadenjata
          Expanded(
            child: isLoading
                ? const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF873F91),
              ),
            )
                : meals.isEmpty
                ? const Center(
              child: Text('No meals found'),
            )
                : GridView.builder(
              padding: const EdgeInsets.fromLTRB(
                16,
                0,
                16,
                20,
              ),
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.82,
              ),
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];

                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/recipe',
                        arguments: meal.id,
                      );
                    },
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        //slika so kopce za omileni
                        Expanded(
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(
                                meal.image,
                                fit: BoxFit.cover,
                                errorBuilder:
                                    (context, error, stackTrace) {
                                  return const Center(
                                    child: Icon(
                                      Icons.restaurant,
                                      size: 45,
                                      color: Color(0xFFC78BCB),
                                    ),
                                  );
                                },
                              ),

                              //kopce za dodavanje i otstranuvanje na omileni
                              Positioned(
                                top: 5,
                                right: 5,
                                child: Container(
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    icon: Icon(
                                      favoriteIds.contains(meal.id)
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: const Color(0xFF873F91),
                                    ),
                                    iconSize: 22,
                                    onPressed: () => toggleFavorite(meal),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: SizedBox(
                            width: double.infinity,
                            child: Text(
                              meal.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF351C3B),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
