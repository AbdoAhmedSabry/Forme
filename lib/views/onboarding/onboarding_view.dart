import 'dart:math';

import 'package:flutter/material.dart';

import 'package:forme/core/responsive/responsive.dart';
import 'package:forme/core/routes/app_routes.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/theme/app_dimens.dart';
import 'package:forme/core/theme/app_text_styles.dart';
import 'package:forme/core/widgets/account_switch.dart';
import 'package:forme/core/widgets/room_photo.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final photo = ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.photo),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const RoomPhoto(),
          Positioned(
            left: 14,
            top: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
              decoration: const ShapeDecoration(color: AppColors.primaryDark, shape: StadiumBorder()),
              child: Text('THE HOME EDIT', style: AppTextStyles.badge),
            ),
          ),
        ],
      ),
    );

    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('01 / 01   •   THE FORME EDIT',
              style: AppTextStyles.eyebrow.copyWith(fontSize: 10, letterSpacing: 1.8)),
          const SizedBox(height: 9),
          Text('Enjoy Your Online\nShopping', style: AppTextStyles.headline),
          const SizedBox(height: 9),
          Text(
            'Considered furniture for the way you live. Find pieces that make a space feel like yours.',
            style: AppTextStyles.body,
          ),
          const SizedBox(height: 19),
          FilledButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.register),
            child: const Text('Get Started'),
          ),
          const SizedBox(height: 10),
          AccountSwitch(
            question: 'Already have an account?',
            action: 'Log in',
            onTap: () => Navigator.pushNamed(context, AppRoutes.login),
          ),
        ],
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.md, 4, AppSpacing.md, 10),
          child: context.isExpanded
              ? Row(
                  children: [
                    Expanded(child: photo),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      child: Center(
                        child: SingleChildScrollView(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: AppSizes.formMaxWidth),
                            child: content,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    child: Center(
                      child: SizedBox(
                        width: min(constraints.maxWidth, 560),
                        height: max(constraints.maxHeight, 640),
                        child: Column(
                          children: [Expanded(child: photo), const SizedBox(height: 19), content],
                        ),
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
