import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tech/core/constants/secure_storage_keys.dart';
import 'package:tech/core/networking/dio_factory.dart';
import 'package:tech/features/shops/data/repositories/shops_repository_impl.dart';
import 'package:tech/features/shops/data/services/shops_api_service.dart';
import 'package:tech/features/shops/domain/repositories/shops_repository.dart';
import 'package:tech/features/shops/domain/usecases/get_shops_usecase.dart';
import 'package:tech/features/shops/presentation/cubits/shops_cubit.dart';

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
  getIt.registerLazySingleton<ShopsApiService>(
    () => ShopsApiService(getIt<Dio>()),
  );
  getIt.registerLazySingleton<ShopsRepository>(
    () => ShopsRepositoryImpl(getIt<ShopsApiService>()),
  );
  getIt.registerLazySingleton<GetShopsUseCase>(
    () => GetShopsUseCase(getIt<ShopsRepository>()),
  );
  getIt.registerFactory<ShopsCubit>(() => ShopsCubit(getIt<GetShopsUseCase>()));
}
