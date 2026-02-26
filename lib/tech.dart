import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech/core/constants/app_strings.dart';
import 'package:tech/core/di/dependency_injection.dart';
import 'package:tech/core/routing/routes.dart';
import 'package:tech/core/themes/theme.dart';
import 'package:tech/features/home/presentation/cubits/home_cubit.dart';

class TechApp extends StatelessWidget {
  const TechApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider<HomeCubit>.value(value: getIt<HomeCubit>())],
      child: MaterialApp.router(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: getTheme(),
        routerConfig: router,
      ),
    );
  }
}
