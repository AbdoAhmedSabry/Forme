import 'package:flutter/material.dart';

import 'package:forme/core/constants/app_assets.dart';
import 'package:forme/core/theme/app_colors.dart';

class RoomPhoto extends StatelessWidget {
  const RoomPhoto({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppAssets.onboardingRoom,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, __, ___) => const ColoredBox(color: AppColors.primarySoft),
    );
  }
}
