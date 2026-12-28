import 'package:forme/models/product.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductRepository {
  Future<List<Product>> getProducts() async {
    final data = await Supabase.instance.client
        .from('products')
        .select('*, categories(name), product_variants(*)')
        .order('id')
        .order('id', referencedTable: 'product_variants');
    return data.map(Product.fromMap).toList();
  }
}
