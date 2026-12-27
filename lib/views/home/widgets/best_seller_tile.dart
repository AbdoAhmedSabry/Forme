import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';
import 'package:forme/models/product.dart';

class BestSellerTile extends StatelessWidget {
  const BestSellerTile({super.key, required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.only(bottom: 7),
        child: ListTile(
          onTap: onTap,
          tileColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: AppColors.border),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
          leading: SizedBox(width: 44, height: 42, child: ProductImage(product.images.first)),
          title: Text(product.name, style: shopText(13)),
          subtitle: Text(product.material, style: shopText(11, FontWeight.w600, AppColors.textSecondary)),
          trailing: Text('\$${product.price}  →', style: shopText(14, FontWeight.w800, AppColors.primary)),
        ),
      );
  }
}
