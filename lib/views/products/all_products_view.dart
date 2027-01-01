import 'package:flutter/material.dart';
import 'package:forme/core/widgets/cart_badge.dart';
import 'package:forme/models/product.dart';
import 'package:forme/views/products/product_grid.dart';

class AllProductsView extends StatefulWidget {
  const AllProductsView({super.key, required this.title, required this.products});

  final String title;
  final List<Product> products;

  @override
  State<AllProductsView> createState() => _AllProductsViewState();
}

class _AllProductsViewState extends State<AllProductsView> {
  final cartKey = GlobalKey();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
          actions: [Padding(padding: const EdgeInsets.all(16), child: CartBadge(key: cartKey))],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ProductGrid(products: widget.products, cartKey: cartKey),
        ),
      );
}
