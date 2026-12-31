import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/models/order.dart';
import 'package:forme/services/order_repository.dart';

class OrderCubit extends Cubit<List<Order>?> {
  OrderCubit(this.repository) : super(null);

  final OrderRepository repository;

  Future<void> load() async {
    final cached = repository.cached();
    if (cached.isNotEmpty) emit(cached);
    try {
      final orders = await repository.getOrders();
      if (!isClosed) emit(orders);
    } catch (error) {
      debugPrint('$error');
      if (!isClosed) emit(cached);
    }
  }
}
