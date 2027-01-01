import 'package:forme/models/product.dart';

enum ProductSort {
  featured('Featured'),
  priceLow('Price: low to high'),
  priceHigh('Price: high to low'),
  rating('Top rated');

  const ProductSort(this.label);

  final String label;
}

class ProductFilter {
  const ProductFilter({this.query = '', this.category = 'All', this.sort = ProductSort.featured, this.maxPrice});

  final String query;
  final String category;
  final ProductSort sort;
  final num? maxPrice;

  bool get searching => query.trim().isNotEmpty || sort != ProductSort.featured || maxPrice != null;

  List<Product> apply(List<Product> products) {
    final text = query.trim().toLowerCase();
    final result = products
        .where((p) =>
            (category == 'All' || p.category == category) &&
            (maxPrice == null || p.price <= maxPrice!) &&
            '${p.name} ${p.material} ${p.category}'.toLowerCase().contains(text))
        .toList();
    if (sort == ProductSort.priceLow) result.sort((a, b) => a.price.compareTo(b.price));
    if (sort == ProductSort.priceHigh) result.sort((a, b) => b.price.compareTo(a.price));
    if (sort == ProductSort.rating) result.sort((a, b) => b.rating.compareTo(a.rating));
    return result;
  }
}
