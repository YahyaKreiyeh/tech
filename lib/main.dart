import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tech/core/di/dependency_injection.dart';
import 'package:tech/tech.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupGetIt();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const TechApp());
}
