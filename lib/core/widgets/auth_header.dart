import 'package:flutter/material.dart';

import 'package:forme/core/theme/app_text_styles.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, required this.eyebrow, required this.title, required this.subtitle});

  final String eyebrow;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(eyebrow, style: AppTextStyles.eyebrow),
        const SizedBox(height: 8),
        Text(title, style: AppTextStyles.headline),
        const SizedBox(height: 8),
        Text(subtitle, style: AppTextStyles.body),
      ],
    );
  }
}
