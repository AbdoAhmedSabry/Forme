import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/shop/shop_cubit.dart';
import 'package:forme/controllers/shop/shop_state.dart';

class CartBadge extends StatelessWidget {
  const CartBadge({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<ShopCubit, ShopState>(
        builder: (context, state) {
          final count = state.cart.fold(0, (sum, item) => sum + item.quantity);
          return TweenAnimationBuilder<double>(
            key: ValueKey(count),
            tween: Tween(begin: 1.4, end: 1),
            duration: const Duration(milliseconds: 500),
            curve: Curves.elasticOut,
            builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
            child: Badge(
              isLabelVisible: count > 0,
              label: Text('$count'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          );
        },
      );
}
