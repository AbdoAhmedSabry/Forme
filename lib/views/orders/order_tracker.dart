import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';

class OrderTracker extends StatelessWidget {
  const OrderTracker(this.status, {super.key});

  final String status;

  static const steps = {'Pending': 'Received', 'Preparing': 'Preparing', 'Shipped': 'On the way', 'Delivered': 'Delivered'};

  @override
  Widget build(BuildContext context) {
    final current = steps.keys.toList().indexOf(status);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          for (final (i, label) in steps.values.indexed)
            Expanded(
              child: Column(
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: i <= current ? 1 : 0),
                    duration: Duration(milliseconds: 400 + i * 300),
                    builder: (_, value, __) => LinearProgressIndicator(value: value, minHeight: 4, backgroundColor: AppColors.border),
                  ),
                  const SizedBox(height: 6),
                  Text(label, style: shopText(10, FontWeight.w700, i <= current ? AppColors.primary : AppColors.textSecondary)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
