import 'package:forme/core/cache/local_cache.dart';
import 'package:forme/models/product.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const _product = '*, categories(name), product_variants(*)';

class ShopRepository {
  SupabaseClient get db => Supabase.instance.client;

  String key(String name) => '${db.auth.currentUser?.id}_$name';

  List<Product> cachedFavorites() => LocalCache.readList(key('favorites'))
      .map((row) => Product.fromMap(row['products']))
      .toList();

  List<CartItem> cachedCart() => LocalCache.readList(key('cart')).map(CartItem.fromMap).toList();

  Future<List<Product>> getFavorites() async {
    final data = await db.from('favorites').select('products($_product)').order('product_id');
    await LocalCache.save(key('favorites'), data);
    return cachedFavorites();
  }

  Future<List<CartItem>> getCart() async {
    final data = await db
        .from('cart_items')
        .select('quantity, product_variants(*, products($_product))')
        .order('variant_id');
    await LocalCache.save(key('cart'), data);
    return cachedCart();
  }

  Future<void> addFavorite(int productId) =>
      db.from('favorites').upsert({'product_id': productId});

  Future<void> removeFavorite(int productId) =>
      db.from('favorites').delete().eq('product_id', productId);

  Future<void> saveItem(int variantId, int quantity) => db.from('cart_items').upsert(
        {'variant_id': variantId, 'quantity': quantity},
        onConflict: 'user_id,variant_id',
      );

  Future<void> removeItem(int variantId) =>
      db.from('cart_items').delete().eq('variant_id', variantId);
}
