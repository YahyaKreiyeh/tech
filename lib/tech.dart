import 'package:flutter/material.dart';
import 'package:tech/core/constants/app_strings.dart';
import 'package:tech/core/routing/routes.dart';
import 'package:tech/core/themes/theme.dart';

class TechApp extends StatelessWidget {
  const TechApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: getTheme(),
      routerConfig: router,
    );
  }
}
