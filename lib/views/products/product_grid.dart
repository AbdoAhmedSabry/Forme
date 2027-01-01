import 'package:flutter/material.dart';
import 'package:forme/core/widgets/fade_in.dart';
import 'package:forme/models/product.dart';
import 'package:forme/views/home/widgets/product_card.dart';
import 'package:forme/views/product/product_details_view.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key, required this.products, required this.cartKey});

  final List<Product> products;
  final GlobalKey cartKey;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const Padding(padding: EdgeInsets.all(32), child: Center(child: Text('No products found')));
    }
    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        mainAxisExtent: 264,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      children: [
        for (final product in products)
          FadeIn(
            key: ValueKey(product.id),
            index: product.id % 4,
            child: ProductCard(
              product: product,
              cartKey: cartKey,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailsView(product: product))),
            ),
          ),
      ],
    );
  }
}
