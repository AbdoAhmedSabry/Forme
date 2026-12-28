import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';
import 'package:forme/models/product.dart';
import 'package:forme/views/product/widgets/color_selector.dart';
import 'package:forme/views/product/widgets/quantity_selector.dart';

class ProductInfo extends StatelessWidget {
  const ProductInfo({super.key, required this.product, required this.color, required this.quantity, required this.onColor, required this.onQuantity});

  final Product product;
  final int color;
  final int quantity;
  final ValueChanged<int> onColor;
  final ValueChanged<int> onQuantity;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(product.category.toUpperCase(), style: shopText(10, FontWeight.w800, AppColors.primary).copyWith(letterSpacing: 1.65)),
        Row(
          children: [
            Expanded(child: Text(product.name, style: shopText(27))),
            const Icon(Icons.star_rounded, size: 16, color: Colors.amber),
            Text(' ${product.rating}', style: shopText(13, FontWeight.w700, AppColors.textSecondary)),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          '${product.material}, crafted for comfort and made to feel at home in your space.',
          style: shopText(14, FontWeight.w500, AppColors.textSecondary),
        ),
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 24,
          runSpacing: 12,
          children: [
            if (product.variants.isNotEmpty)
              ColorSelector(variants: product.variants, selected: color, onSelected: onColor),
            QuantitySelector(quantity: quantity, onChanged: onQuantity),
          ],
        ),
      ],
    );
  }
}
