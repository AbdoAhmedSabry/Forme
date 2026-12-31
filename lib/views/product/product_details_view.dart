import 'package:flutter/services.dart';
import 'package:forme/core/widgets/cart_badge.dart';
import 'package:forme/core/widgets/fly_to_cart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/shop/shop_cubit.dart';
import 'package:forme/controllers/shop/shop_state.dart';
import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';
import 'package:forme/models/product.dart';
import 'package:forme/views/product/widgets/product_gallery.dart';
import 'package:forme/views/product/widgets/product_info.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  int _image = 0;
  int _quantity = 1;
  int _color = 0;
  bool _show3d = false;
  final cartKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final variants = widget.product.variants;
    final variant = variants.isEmpty ? null : variants[_color];
    final photos = ProductGallery(
      images: variant?.images ?? [],
      glbUrl: variant?.glbUrl,
      show3d: _show3d,
      onToggle: () => setState(() => _show3d = !_show3d),
      selected: _image,
      onSelected: (index) => setState(() => _image = index),
    );
    final gallery = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        photos,
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Coming soon'))),
          icon: const Icon(Icons.view_in_ar),
          label: const Text('View in your space'),
        ),
      ],
    );
    final info = ProductInfo(
      product: widget.product,
      color: _color,
      quantity: _quantity,
      onColor: (color) => setState(() {
        _color = color;
        _image = 0;
      }),
      onQuantity: (quantity) => setState(() => _quantity = quantity),
    );
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: wide ? 900 : 520),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAction(icon: Icons.chevron_left, onTap: () => Navigator.maybePop(context)),
                    Text('Product details', style: shopText(17)),
                    CartBadge(key: cartKey),
                    BlocBuilder<ShopCubit, ShopState>(
                      builder: (context, state) => AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder: (child, a) => ScaleTransition(scale: a, child: child),
                        child: CircleAction(
                          key: ValueKey(state.isFavorite(widget.product.id)),
                          icon: state.isFavorite(widget.product.id) ? Icons.favorite : Icons.favorite_border,
                          onTap: () {
                            HapticFeedback.lightImpact();
                            context.read<ShopCubit>().toggleFavorite(widget.product.id);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                if (wide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: gallery),
                      const SizedBox(width: 24),
                      Expanded(child: info),
                    ],
                  )
                else ...[
                  gallery,
                  const SizedBox(height: 15),
                  info,
                ],
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 10, 24, 8),
          child: FilledButton(
            onPressed: variant == null
                ? null
                : () async {
                    final messenger = ScaffoldMessenger.of(context);
                    flyToCart(context, cartKey, variant.images.firstOrNull);
                    final done = await context.read<ShopCubit>().add(variant.id, _quantity);
                    messenger.showSnackBar(SnackBar(content: Text(done ? 'Added to cart' : 'Could not add')));
                  },
            child: Text('Add to Cart  |  \$${widget.product.price * _quantity}'),
          ),
        ),
      ),
    );
  }
}
