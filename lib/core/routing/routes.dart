import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tech/core/di/dependency_injection.dart';
import 'package:tech/core/routing/route_names.dart';
import 'package:tech/features/shops/presentation/cubits/shops_cubit.dart';
import 'package:tech/features/shops/presentation/views/shops_view.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: RouteNames.home.path,
  routes: [
    GoRoute(
      path: RouteNames.home.path,
      name: RouteNames.home.name,
      builder: (context, state) => BlocProvider<ShopsCubit>(
        create: (_) => getIt<ShopsCubit>()..loadShops(),
        child: const ShopsView(),
      ),
    ),
  ],
);
