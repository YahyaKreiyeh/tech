import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tech/core/routing/route_names.dart';
import 'package:tech/features/home/presentation/views/home_view.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: RouteNames.home.path,
  routes: [
    GoRoute(
      path: RouteNames.home.path,
      name: RouteNames.home.name,
      builder: (context, state) => const HomeView(),
    ),
  ],
);
