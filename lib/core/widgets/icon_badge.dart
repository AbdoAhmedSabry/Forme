import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/theme/app_dimens.dart';

class IconBadge extends StatelessWidget {
  const IconBadge({super.key, required this.asset});

  final String asset;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(AppRadius.iconBadge),
      ),
      child: SvgPicture.asset(asset, width: 27, height: 27),
    );
  }
}
