import 'package:forme/core/cache/local_cache.dart';
import 'package:forme/models/order.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class OrderRepository {
  SupabaseClient get db => Supabase.instance.client;

  String get key => '${db.auth.currentUser?.id}_orders';

  List<Order> cached() => LocalCache.readList(key).map(Order.fromMap).toList();

  Future<List<Order>> getOrders() async {
    final data = await db.from('orders').select().order('id', ascending: false);
    await LocalCache.save(key, data);
    return cached();
  }

  Map<String, dynamic> get address => Map<String, dynamic>.from(LocalCache.read('address') as Map? ?? {});

  Future<void> placeOrder(Map<String, String> address) async {
    await db.rpc('place_order', params: {'address': address});
    await LocalCache.save('address', address);
  }
}
