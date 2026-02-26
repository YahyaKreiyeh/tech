import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tech/core/constants/secure_storage_keys.dart';
import 'package:tech/core/networking/dio_factory.dart';
import 'package:tech/features/home/presentation/cubits/home_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  if (getIt.isRegistered<Dio>()) return;

  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  const secureStorage = FlutterSecureStorage();
  getIt.registerLazySingleton<FlutterSecureStorage>(() => secureStorage);

  String? token;
  try {
    token = await secureStorage.read(key: SecureStorageKeys.authToken);
  } catch (_) {
    token = null;
  }
  DioFactory.setAuthToken(token);

  getIt.registerLazySingleton<Dio>(DioFactory.create);
  getIt.registerLazySingleton<HomeCubit>(HomeCubit.new);
}
