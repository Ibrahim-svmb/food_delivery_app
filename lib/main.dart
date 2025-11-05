import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery_app_1/services/auth/auth_gate.dart';
import 'package:food_delivery_app_1/firebase_options.dart';
import 'package:food_delivery_app_1/models/restaurant.dart';
import 'package:food_delivery_app_1/themes/theme_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(MultiProvider(providers: [
    //theme provider
    ChangeNotifierProvider(create: (context) => ThemeProvider()),
    //restaurant_provider
    ChangeNotifierProvider(create: (context) => Restaurant()),
  ], child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: const AuthGate(),
          theme: themeProvider.themeData,
        );
      },
    );
  }
}
