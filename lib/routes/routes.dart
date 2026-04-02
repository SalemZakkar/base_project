import 'package:base_project/features/core/presentation/page/home_page.dart';
import 'package:core_package/core_package.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static final rootNavigatorKey = GlobalKey<NavigatorState>();

  static late GoRouter goRouterConfig;

  static void init(String initial) {
    goRouterConfig = GoRouter(
      routes: routes,
      initialLocation: initial,
      navigatorKey: rootNavigatorKey,
    );
  }

  static List<RouteBase> routes = [
    GoRoute(
      builder: (context, state) => HomePage(),
      path: HomePage.path,
    ),
  ];
}
