import 'package:flutter/material.dart';
import 'package:tech/core/constants/app_strings.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text(AppStrings.homeTitle)));
  }
}
