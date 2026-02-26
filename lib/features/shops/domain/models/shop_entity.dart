class ShopEntity {
  final String id;
  final String name;
  final String description;
  final String coverPhotoUrl;
  final String etaText;
  final int etaMinutes;
  final double minimumOrderAmount;
  final String minimumOrderCurrency;
  final String locationText;
  final bool isOpen;

  const ShopEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.coverPhotoUrl,
    required this.etaText,
    required this.etaMinutes,
    required this.minimumOrderAmount,
    required this.minimumOrderCurrency,
    required this.locationText,
    required this.isOpen,
  });
}
