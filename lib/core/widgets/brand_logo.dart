import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:forme/core/constants/app_assets.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/theme/app_dimens.dart';
import 'package:forme/core/theme/app_text_styles.dart';

class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppRadius.emblem),
          ),
          child: SvgPicture.asset(AppAssets.arch, width: 24, height: 24),
        ),
        const SizedBox(width: AppSpacing.xs),
        Text('forme.', style: AppTextStyles.brand),
      ],
    );
  }
}
