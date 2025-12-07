import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/categories_screen.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  await NotificationService.init();
  await NotificationService.showInstantNotification();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Recipes App",
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,   
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      home: const CategoriesScreen(),
    );
  }
}
