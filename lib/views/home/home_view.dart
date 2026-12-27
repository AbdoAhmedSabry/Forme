import 'package:flutter/material.dart';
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

  void _open(Product product) => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProductDetailsView(product: product)),
      );

  @override
  Widget build(BuildContext context) {
    bool visible(Product p) => _category == 'All' || p.category == _category;

    return Scaffold(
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
                CategoryChips(
                  selected: _category,
                  onSelected: (name) => setState(() => _category = name),
                ),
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
                  children: Product.newArrivals.where(visible).map((p) => ProductCard(product: p, onTap: () => _open(p))).toList(),
                ),
                SectionHeading(title: 'Best Seller', action: 'See all', onAction: () {}),
                ...Product.bestSellers.where(visible).map((p) => BestSellerTile(product: p, onTap: () => _open(p))),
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
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Favorite'),
          NavigationDestination(icon: Icon(Icons.crop_free), label: 'Scan'),
          NavigationDestination(icon: Icon(Icons.shopping_bag_outlined), label: 'Cart'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
