import 'package:forme/core/widgets/fly_to_cart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/shop/shop_cubit.dart';
import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';
import 'package:forme/models/product.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onTap, required this.cartKey});

  final Product product;
  final VoidCallback onTap;
  final GlobalKey cartKey;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: cardBox(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(color: productTileColor, borderRadius: BorderRadius.circular(12)),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Hero(tag: product.id, child: ProductImage(product.image)),
                      if (product.isNew)
                        const Positioned(left: 7, top: 7, child: Badge(label: Text('NEW'), backgroundColor: Color(0xFFE94B35))),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(child: Text(product.material, maxLines: 1, style: shopText(11, FontWeight.w600, AppColors.textSecondary))),
                  const Icon(Icons.star_rounded, size: 13, color: Colors.amber),
                  Text(' ${product.rating}', style: shopText(11, FontWeight.w700, AppColors.textSecondary)),
                ],
              ),
              Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: shopText(14)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('\$${product.price}', style: shopText(17, FontWeight.w800, AppColors.primary)),
                  CircleAction(icon: Icons.add, onTap: () async {
                    if (product.variants.isEmpty) return;
                    final messenger = ScaffoldMessenger.of(context);
                    flyToCart(context, cartKey, product.image);
                    final done = await context.read<ShopCubit>().add(product.variants.first.id);
                    messenger.showSnackBar(SnackBar(content: Text(done ? 'Added to cart' : 'Could not add')));
                  }, filled: true, size: 32),
                ],
              ),
            ],
          ),
        ),
      );
  }
}
