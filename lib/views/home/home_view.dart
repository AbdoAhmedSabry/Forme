import 'package:forme/models/product_filter.dart';
import 'package:forme/views/home/widgets/filter_sheet.dart';
import 'package:forme/views/products/all_products_view.dart';
import 'package:forme/views/products/product_grid.dart';
import 'package:forme/core/widgets/cart_badge.dart';
import 'package:forme/views/home/widgets/offers_banner.dart';
import 'package:forme/views/profile/profile_view.dart';
import 'package:forme/controllers/shop/shop_cubit.dart';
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
import 'package:forme/views/home/widgets/search_filter_bar.dart';
import 'package:forme/views/home/widgets/section_heading.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  ProductFilter filter = const ProductFilter();
  final search = TextEditingController();
  final cartKey = GlobalKey();

  void update({String? query, String? category}) => setState(() => filter = ProductFilter(
        query: query ?? filter.query,
        category: category ?? filter.category,
        sort: filter.sort,
        maxPrice: filter.maxPrice,
      ));

  Future<void> openFilter() async {
    final result = await showModalBottomSheet<(ProductSort, num?)>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => FilterSheet(sort: filter.sort, maxPrice: filter.maxPrice),
    );
    if (result == null || !mounted) return;
    setState(() => filter = ProductFilter(query: filter.query, category: filter.category, sort: result.$1, maxPrice: result.$2));
  }

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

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
                SearchFilterBar(controller: search, onChanged: (text) => update(query: text), onFilter: openFilter),
                const SizedBox(height: 12),
                if (!filter.searching) ...const [OffersBanner(), SizedBox(height: 12)],
                CategoryChips(
                  selected: filter.category,
                  onSelected: (name) => update(category: name),
                ),
                const SizedBox(height: 12),
                BlocBuilder<ProductCubit, ProductState>(
                  builder: (context, state) => switch (state) {
                    ProductLoading() => const Skeleton(),
                    ProductError() => TextButton(
                        onPressed: context.read<ProductCubit>().load,
                        child: const Text('Could not load products. Try again'),
                      ),
                    ProductLoaded() when filter.searching => ProductGrid(products: filter.apply(state.products), cartKey: cartKey),
                    ProductLoaded() => Column(
                        children: [
                          SectionHeading(
                            title: 'New arrivals',
                            action: 'View all',
                            onAction: () => _push(AllProductsView(title: 'New arrivals', products: state.products.where((p) => p.isNew).toList())),
                          ),
                          ProductGrid(products: filter.apply(state.products).where((p) => p.isNew).toList(), cartKey: cartKey),
                          SectionHeading(
                            title: 'Best Seller',
                            action: 'See all',
                            onAction: () => _push(AllProductsView(title: 'Best Seller', products: state.products.where((p) => p.isBestSeller).toList())),
                          ),
                          for (final product in filter.apply(state.products).where((p) => p.isBestSeller))
                            BestSellerTile(product: product, onTap: () => _open(product)),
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
