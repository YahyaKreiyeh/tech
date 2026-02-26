import 'package:tech/core/constants/app_strings.dart';
import 'package:tech/features/shops/data/models/shop_model.dart';
import 'package:tech/features/shops/domain/models/shop_entity.dart';

extension ShopModelMapper on ShopModel? {
  ShopEntity toDomain() {
    final name = _getPreferredText(this?.shopName, AppStrings.unknownShop);
    final description = _getPreferredText(
      this?.description,
      AppStrings.noDescription,
    );

    final etaTextRaw = (this?.estimatedDeliveryTime ?? '').trim();
    final etaText = etaTextRaw.isEmpty ? 'N/A' : etaTextRaw;
    final etaMinutes = _extractEtaMinutes(etaTextRaw);

    final minimumAmount = this?.minimumOrder?.amount?.toDouble() ?? 0;
    final minimumCurrencyRaw = (this?.minimumOrder?.currency ?? '').trim();
    final minimumCurrency = minimumCurrencyRaw.isNotEmpty
        ? minimumCurrencyRaw
        : 'S.P';

    final locationText = _formatLocation(this?.address);

    final rawId = (this?.id ?? '').trim();
    final fallbackId =
        '${name.replaceAll(' ', '_')}_${etaMinutes}_$minimumAmount';

    return ShopEntity(
      id: rawId.isNotEmpty ? rawId : fallbackId,
      name: name,
      description: description,
      coverPhotoUrl: (this?.coverPhoto ?? '').trim(),
      etaText: etaText,
      etaMinutes: etaMinutes,
      minimumOrderAmount: minimumAmount,
      minimumOrderCurrency: minimumCurrency,
      locationText: locationText,
      isOpen: this?.availability ?? false,
    );
  }
}

String _getPreferredText(LocalizedTextModel? textModel, String fallback) {
  final english = (textModel?.en ?? '').trim();
  if (english.isNotEmpty) return english;

  final arabic = (textModel?.ar ?? '').trim();
  if (arabic.isNotEmpty) return arabic;

  return fallback;
}

int _extractEtaMinutes(String value) {
  final match = RegExp(r'(\d+)').firstMatch(value);
  if (match == null) return 999999;
  return int.tryParse(match.group(1) ?? '') ?? 999999;
}

String _formatLocation(AddressModel? address) {
  final parts = [address?.street, address?.city, address?.state]
      .map((value) => (value ?? '').trim())
      .where((value) => value.isNotEmpty)
      .toList();

  if (parts.isEmpty) {
    return AppStrings.unknownLocation;
  }

  return parts.join(', ');
}
