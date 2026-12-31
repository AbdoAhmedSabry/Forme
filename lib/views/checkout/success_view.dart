import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/fade_in.dart';
import 'package:forme/core/widgets/product_widgets.dart';
import 'package:forme/views/orders/orders_view.dart';

class SuccessView extends StatelessWidget {
  const SuccessView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 900),
                curve: Curves.elasticOut,
                builder: (_, value, child) => Transform.scale(scale: value, child: child),
                child: const CircleAvatar(
                  radius: 56,
                  backgroundColor: AppColors.primary,
                  child: Icon(Icons.check, size: 60, color: AppColors.surface),
                ),
              ),
              const SizedBox(height: 24),
              FadeIn(index: 4, child: Text('Order placed!', style: shopText(28))),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const OrdersView())),
                child: const Text('View my orders'),
              ),
              TextButton(
                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                child: const Text('Continue shopping'),
              ),
            ],
          ),
        ),
      );
}
