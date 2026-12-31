import 'package:forme/core/cache/local_cache.dart';
import 'package:forme/models/product.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductRepository {
  List<Product> cached() => LocalCache.readList('products').map(Product.fromMap).toList();

  Future<List<Product>> getProducts() async {
    final data = await Supabase.instance.client
        .from('products')
        .select('*, categories(name), product_variants(*)')
        .order('id')
        .order('id', referencedTable: 'product_variants');
    await LocalCache.save('products', data);
    return data.map(Product.fromMap).toList();
  }
}
