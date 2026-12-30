# Recipe App - 233167

Лабораториска вежба 3 - Мобилни информациски системи  
Flutter апликација за пребарување, преглед и зачувување омилени рецепти со користење на TheMealDB API и Firebase.

## Функционалности

- Листа од категории на јадења со слика, име и краток опис.
- Пребарување категории според име.
- Приказ на јадења од избрана категорија во Grid распоред.
- Пребарување јадења според внесен текст.
- Детален преглед на рецепт со слика и име.
- Приказ на состојки и потребни количини.
- Приказ на инструкции за подготовка.
- YouTube линк за видео-рецепт доколку е достапен.
- Копче за прикажување случаен рецепт (Random Recipe).
- Додавање и отстранување рецепти од омилени со помош на копче на картичките.
- Посебен екран за преглед на омилените рецепти (My Favorites).
- Локално зачувување на омилените рецепти со SharedPreferences.
- Поврзување на апликацијата со Firebase.
- Firebase Cloud Messaging за примање Push Notifications.
- Локални нотификации за дневен потсетник во 10:00 часот.
- Потсетување на корисникот да ја отвори апликацијата и да открие случаен рецепт на денот.

## API

TheMealDB API - [https://www.themealdb.com/api.php](https://www.themealdb.com/api.php)

- `categories.php` - преземање на сите категории.
- `filter.php?c={category}` - преземање јадења од избрана категорија.
- `search.php?s={query}` - пребарување јадења.
- `lookup.php?i={id}` - преземање детали за рецепт.
- `random.php` - преземање случаен рецепт.

## Firebase

Firebase - [https://firebase.google.com/](https://firebase.google.com/)

- Firebase Core - иницијализација и поврзување на апликацијата со Firebase.
- Firebase Cloud Messaging (FCM) - примање Push Notifications.
- Firebase Messaging - обработка на нотификации во преден план и позадина.
- Local Notifications - прикажување локални нотификации и дневни потсетници.

## Структура

- `lib/models/category.dart` - модел за категорија.
- `lib/models/meal.dart` - модел за јадење.
- `lib/models/recipe.dart` - модел за детален рецепт.
- `lib/services/meal_service.dart` - API повици кон TheMealDB.
- `lib/services/favorites_service.dart` - зачувување и управување со омилените рецепти.
- `lib/services/notification_service.dart` - Firebase Push Notifications.
- `lib/services/local_notification_service.dart` - локални нотификации и дневни потсетници.
- `lib/screens/categories_screen.dart` - почетен екран со категории.
- `lib/screens/meals_screen.dart` - екран со јадења од избрана категорија.
- `lib/screens/recipe_screen.dart` - детален преглед на рецепт.
- `lib/screens/favorites_screen.dart` - екран со омилени рецепти.
- `lib/firebase_options.dart` - Firebase конфигурација.
- `lib/main.dart` - старт на апликацијата, иницијализација на Firebase, тема и навигација.
- `screenshots/` - слики од изгледот и функционалностите на апликацијата.

## Screenshots

![](screenshots/home.png)
![](screenshots/notifications.png)
![](screenshots/firebase_push_notification.png)
![](screenshots/dessert_favourite.png)
![](screenshots/pasta_favourite.png)
![](screenshots/favourites.png)
![](screenshots/recipe_details_1.png)
![](screenshots/recipe_details_2.png)
