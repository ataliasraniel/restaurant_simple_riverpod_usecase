import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_simple_riverpod_usecase/features/home/home_screen.dart';
import 'package:restaurant_simple_riverpod_usecase/features/public/splash/splash_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(routes: routes, initialRoute: '/'),
    );
  }
}

Map<String, WidgetBuilder> routes = {
  '/home': (context) => HomeScreen(),
  '/': (context) => SplashScreen(),
  // '/cart': (context) => CartScreen(),
};
