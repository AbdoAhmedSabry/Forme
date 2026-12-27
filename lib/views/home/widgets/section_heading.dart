import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';

class SectionHeading extends StatelessWidget {
  const SectionHeading({super.key, required this.title, required this.action, required this.onAction});

  final String title;
  final String action;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: shopText(22)),
            TextButton(onPressed: onAction, child: Text('$action →', style: shopText(12, FontWeight.w800, AppColors.primary))),
          ],
        ),
      );
  }
}
