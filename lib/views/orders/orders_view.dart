import 'package:forme/views/orders/order_tracker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forme/controllers/order/order_cubit.dart';
import 'package:forme/core/widgets/fade_in.dart';
import 'package:forme/core/widgets/product_widgets.dart';
import 'package:forme/models/order.dart';
import 'package:forme/services/order_repository.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => OrderCubit(OrderRepository())..load(),
        child: Scaffold(
          appBar: AppBar(title: const Text('My orders')),
          body: BlocBuilder<OrderCubit, List<Order>?>(
            builder: (context, orders) {
              if (orders == null) return const Center(child: CircularProgressIndicator());
              if (orders.isEmpty) return const Center(child: Text('No orders to show'));
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  for (final (i, order) in orders.indexed)
                    FadeIn(
                      index: i < 5 ? i : 5,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: cardBox(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Order #${order.id}', style: shopText(16)),
                            OrderTracker(order.status),
                            Text('${order.date.day}/${order.date.month}/${order.date.year}'),
                            for (final item in order.items) Text(item),
                            const SizedBox(height: 6),
                            Text('\$${order.total}', style: shopText(18)),
                          ],
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      );
}
