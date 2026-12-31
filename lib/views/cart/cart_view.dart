import 'package:forme/views/checkout/checkout_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/shop/shop_cubit.dart';
import 'package:forme/controllers/shop/shop_state.dart';
import 'package:forme/core/widgets/fade_in.dart';
import 'package:forme/core/widgets/product_widgets.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ShopCubit>();
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: BlocBuilder<ShopCubit, ShopState>(
        builder: (context, state) => state.cart.isEmpty
            ? const Center(child: Text('Your cart is empty'))
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  for (final (i, item) in state.cart.indexed)
                    FadeIn(
                      key: ValueKey(item.variant.id),
                      index: i,
                      child: Dismissible(
                        key: ValueKey(item.variant.id),
                        confirmDismiss: (_) => cubit.remove(item.variant.id),
                        child: ListTile(
                          leading: SizedBox(width: 56, child: ProductImage(item.variant.images.firstOrNull)),
                          title: Text(item.product.name),
                          subtitle: Text('${item.variant.name} · \$${item.product.price}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () => item.quantity > 1
                                    ? cubit.setQuantity(item.variant.id, item.quantity - 1)
                                    : cubit.remove(item.variant.id),
                                icon: const Icon(Icons.remove),
                              ),
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 250),
                                transitionBuilder: (child, a) => ScaleTransition(scale: a, child: child),
                                child: Text('${item.quantity}', key: ValueKey(item.quantity)),
                              ),
                              IconButton(
                                onPressed: () => cubit.setQuantity(item.variant.id, item.quantity + 1),
                                icon: const Icon(Icons.add),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  const Divider(),
                  Text('Total: \$${state.total}', style: shopText(22)),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CheckoutView())),
                    child: const Text('Checkout'),
                  ),
                ],
              ),
      ),
    );
  }
}
