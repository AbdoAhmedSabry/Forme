import 'package:forme/core/widgets/cart_badge.dart';
import 'package:forme/views/home/widgets/offers_banner.dart';
import 'package:forme/views/profile/profile_view.dart';
import 'package:forme/controllers/shop/shop_cubit.dart';
import 'package:forme/core/widgets/fade_in.dart';
import 'package:forme/core/widgets/skeleton.dart';
import 'package:forme/views/cart/cart_view.dart';
import 'package:forme/views/favorites/favorites_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/product/product_cubit.dart';
import 'package:forme/controllers/product/product_state.dart';
import 'package:forme/services/product_repository.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';
import 'package:forme/models/product.dart';
import 'package:forme/views/product/product_details_view.dart';
import 'package:forme/views/home/widgets/best_seller_tile.dart';
import 'package:forme/views/home/widgets/category_chips.dart';
import 'package:forme/views/home/widgets/home_header.dart';
import 'package:forme/views/home/widgets/product_card.dart';
import 'package:forme/views/home/widgets/search_filter_bar.dart';
import 'package:forme/views/home/widgets/section_heading.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String _category = 'All';
  final cartKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    context.read<ShopCubit>().load();
  }

  void _push(Widget page) => Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  void _open(Product product) => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProductDetailsView(product: product)),
      );

  @override
  Widget build(BuildContext context) {
    bool visible(Product p) => _category == 'All' || p.category == _category;

    return BlocProvider(
      create: (_) => ProductCubit(ProductRepository())..load(),
      child: Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 10, 24, 16),
              children: [
                const HomeHeader(),
                const SizedBox(height: 14),
                SearchFilterBar(onFilter: () {}),
                const SizedBox(height: 12),
                const OffersBanner(),
                const SizedBox(height: 12),
                CategoryChips(
                  selected: _category,
                  onSelected: (name) => setState(() => _category = name),
                ),
                BlocBuilder<ProductCubit, ProductState>(
                  builder: (context, state) => switch (state) {
                    ProductLoading() => const Skeleton(),
                    ProductError() => TextButton(
                        onPressed: context.read<ProductCubit>().load,
                        child: const Text('Could not load products. Try again'),
                      ),
                    ProductLoaded() => Column(
                        children: [
                SectionHeading(title: 'New arrivals', action: 'View all', onAction: () {}),
                GridView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 220,
                    mainAxisExtent: 264,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  children: state.products.where((p) => p.isNew && visible(p)).map((p) => FadeIn(index: p.id % 4, child: ProductCard(cartKey: cartKey, product: p, onTap: () => _open(p)))).toList(),
                ),
                SectionHeading(title: 'Best Seller', action: 'See all', onAction: () {}),
                ...state.products.where((p) => p.isBestSeller && visible(p)).map((p) => BestSellerTile(product: p, onTap: () => _open(p))),
                        ],
                      ),
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primarySoft,
        height: 64,
        selectedIndex: 0,
        onDestinationSelected: (i) {
          if (i == 1) _push(const FavoritesView());
          if (i == 3) _push(const CartView());
          if (i == 4) _push(const ProfileView());
        },
        destinations: [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Favorite'),
          NavigationDestination(icon: Icon(Icons.crop_free), label: 'Scan'),
          NavigationDestination(icon: CartBadge(key: cartKey), selectedIcon: const Icon(Icons.shopping_bag), label: 'Cart'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
      ),
    );
  }
}
