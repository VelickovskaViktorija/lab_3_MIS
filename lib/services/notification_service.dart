import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';
import '../screens/meal_detail_screen.dart';
import '../services/meal_api_service.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings =
        InitializationSettings(android: androidSettings);


    await _notifications.initialize(
      settings,
      onDidReceiveNotificationResponse: (response) async {
        if (response.payload == "random_meal") {
          final api = MealApiService();
          final meal = await api.fetchRandomMeal();

          navigatorKey.currentState?.push(
            MaterialPageRoute(
              builder: (_) => MealDetailScreen(mealId: meal.id),
            ),
          );
        }
      },
    );
  }

  //vednas stiga notifikacijata, no moze da se promeni vo bilo koe vreme
  static Future<void> showInstantNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'instant_channel',
      'Instant Notifications',
      channelDescription: 'Notification to view the recipe of the day',
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails notifDetails =
        NotificationDetails(android: androidDetails);

    await _notifications.show(
      999,
      'Рецепт на денот 🍽️',
      'Кликни и види random рецепт!',
      notifDetails,
      payload: "random_meal", 
    );
  }
}


final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
