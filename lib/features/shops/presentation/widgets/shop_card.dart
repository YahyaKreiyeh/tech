import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tech/core/constants/app_strings.dart';
import 'package:tech/features/shops/domain/models/shop_entity.dart';

class ShopCard extends StatelessWidget {
  final ShopEntity shop;

  const ShopCard({super.key, required this.shop});

  @override
  Widget build(BuildContext context) {
    final badgeColor = shop.isOpen ? Colors.green : Colors.red;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: _ShopImage(imageUrl: shop.coverPhotoUrl),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    shop.isOpen ? AppStrings.open : AppStrings.closed,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(shop.name, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(
                  shop.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                _DetailRow(
                  icon: Icons.schedule,
                  label: AppStrings.etaLabel,
                  value: shop.etaText,
                ),
                const SizedBox(height: 8),
                _DetailRow(
                  icon: Icons.shopping_bag,
                  label: AppStrings.minOrderLabel,
                  value:
                      '${_formatAmount(shop.minimumOrderAmount)} ${shop.minimumOrderCurrency}',
                ),
                const SizedBox(height: 8),
                _DetailRow(
                  icon: Icons.location_on,
                  label: AppStrings.locationLabel,
                  value: shop.locationText,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16),
        const SizedBox(width: 6),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: Theme.of(context).textTheme.bodySmall,
              children: [
                TextSpan(
                  text: '$label: ',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                TextSpan(text: value),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ShopImage extends StatelessWidget {
  final String imageUrl;

  const _ShopImage({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    if (imageUrl.trim().isEmpty) {
      return const ColoredBox(
        color: Colors.black12,
        child: Center(child: Icon(Icons.storefront, size: 40)),
      );
    }

    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.cover,
      placeholder: (_, _) => const ColoredBox(color: Colors.black12),
      errorWidget: (_, _, _) => const ColoredBox(
        color: Colors.black12,
        child: Center(child: Icon(Icons.broken_image)),
      ),
    );
  }
}

String _formatAmount(double amount) {
  if (amount == amount.truncateToDouble()) {
    return amount.toInt().toString();
  }
  return amount.toStringAsFixed(2);
}
