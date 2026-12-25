import 'package:flutter/material.dart';

import 'package:forme/core/theme/app_colors.dart';

abstract final class AppTextStyles {
  static const fontFamily = 'Urbanist';

  static TextStyle _style(
    double size,
    double lineHeight,
    FontWeight weight, {
    Color color = AppColors.textPrimary,
    double spacing = 0,
  }) =>
      TextStyle(
        fontFamily: fontFamily,
        fontSize: size,
        height: lineHeight / size,
        fontWeight: weight,
        color: color,
        letterSpacing: spacing,
      );

  static final wordmark = _style(56, 62, FontWeight.w800, color: AppColors.surface, spacing: -0.65);
  static final signature = _style(11, 15, FontWeight.w800, color: AppColors.textOnDarkMuted, spacing: 2.5);
  static final brand = _style(29, 35, FontWeight.w800, color: AppColors.primary, spacing: -1.2);

  static final headline = _style(32, 35, FontWeight.w800, spacing: -0.65);
  static final otpDigit = _style(24, 26, FontWeight.w800);
  static final eyebrow = _style(11, 15, FontWeight.w800, color: AppColors.primary, spacing: 2);
  static final badge = _style(10, 14, FontWeight.w800, color: AppColors.surface, spacing: 1.3);

  static final body = _style(15, 20, FontWeight.w500, color: AppColors.textSecondary);
  static final input = _style(14, 17, FontWeight.w500);
  static final hint = _style(14, 17, FontWeight.w500, color: AppColors.textSecondary);
  static final label = _style(13, 16, FontWeight.w700);
  static final caption = _style(13, 18, FontWeight.w600, color: AppColors.textSecondary);

  static final button = _style(16, 19, FontWeight.w700);
  static final socialButton = _style(15, 20, FontWeight.w700);
  static final link = _style(14, 19, FontWeight.w800, color: AppColors.primary);
  static final linkMuted = _style(14, 19, FontWeight.w500, color: AppColors.textSecondary);
}
