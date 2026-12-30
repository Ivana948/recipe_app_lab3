//inicijalizacija na firebase i notifikacii
//importiranje na potrebnite ekrani i servisi

import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'firebase_options.dart';

import 'screens/categories_screen.dart';
import 'screens/meals_screen.dart';
import 'screens/recipe_screen.dart';
import 'screens/favorites_screen.dart';
import 'services/notification_service.dart';
import 'services/local_notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(
    firebaseMessagingBackgroundHandler,
  );

  await LocalNotificationService.initialize();
  await NotificationService.initialize();
  await LocalNotificationService.scheduleDailyReminder();

  runApp(const RecipeApp());
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const berry = Color(0xFF873F91);
    const background = Color(0xFFF8F1F8);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe App',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: berry,
          primary: berry,
          surface: background,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF1E4F2),
          foregroundColor: Color(0xFF351C3B),
          centerTitle: true,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,
          shadowColor: Color(0x337A4380),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: Color(0xFFE5D3E8),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: berry,
              width: 1.5,
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const CategoriesScreen(),
        '/meals': (context) {
          final category =
          ModalRoute.of(context)!.settings.arguments as String;
          return MealsScreen(category: category);
        },
        '/recipe': (context) {
          final mealId =
          ModalRoute.of(context)!.settings.arguments as String;
          return RecipeScreen(mealId: mealId);
        },
        '/favorites': (context) => const FavoritesScreen(),
      },
    );
  }
}
