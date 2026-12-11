import 'package:flutter/material.dart';

import '../models/food.dart';
import '../pages/cart_page.dart';
import '../pages/detail_page.dart';
import '../pages/home_page.dart';

class AppRoutes {
  static const String home = '/';
  static const String detail = '/detail';
  static const String cart = '/cart';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case detail:
        final food = settings.arguments as Food;
        return PageRouteBuilder(
          settings: settings,
          transitionDuration: const Duration(milliseconds: 400),
          pageBuilder: (_, __, ___) => DetailPage(food: food),
          transitionsBuilder: (_, animation, __, child) =>
              FadeTransition(opacity: animation, child: child),
        );
      case cart:
        return MaterialPageRoute(builder: (_) => const CartPage());
      default:
        return MaterialPageRoute(builder: (_) => const HomePage());
    }
  }
}
