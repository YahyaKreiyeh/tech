class ApiConstants {
  ApiConstants._();

  static const String apiBaseUrlDefineKey = 'API_BASE_URL';
  static const String shopSecretKeyDefineKey = 'SHOP_SECRET_KEY';
  static const String shopDeviceKindDefineKey = 'SHOP_DEVICE_KIND';

  static const String baseUrl = String.fromEnvironment(
    apiBaseUrlDefineKey,
    defaultValue: 'https://api.orianosy.com/',
  );

  static const String shopSecretKey = String.fromEnvironment(
    shopSecretKeyDefineKey,
  );

  static const String shopDeviceKind = String.fromEnvironment(
    shopDeviceKindDefineKey,
    defaultValue: 'android',
  );

  static const String findAllShopsPath = 'shop/test/find/all/shop';

  static String? get runtimeConfigurationError {
    if (shopSecretKey.trim().isEmpty) {
      return 'Missing $shopSecretKeyDefineKey. Pass '
          '--dart-define=$shopSecretKeyDefineKey=<value>.';
    }
    return null;
  }
}
