import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/shop/shop_cubit.dart';
import 'package:forme/controllers/shop/shop_state.dart';
import 'package:forme/core/widgets/fade_in.dart';
import 'package:forme/views/home/widgets/best_seller_tile.dart';
import 'package:forme/views/product/product_details_view.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Favorites')),
        body: BlocBuilder<ShopCubit, ShopState>(
          builder: (context, state) => state.favorites.isEmpty
              ? const Center(child: Text('No favorites yet'))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    for (final (i, product) in state.favorites.indexed)
                      FadeIn(
                        index: i,
                        child: BestSellerTile(
                          product: product,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => ProductDetailsView(product: product)),
                          ),
                        ),
                      ),
                  ],
                ),
        ),
      );
}
